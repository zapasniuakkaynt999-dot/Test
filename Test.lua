LocalScript (StarterPlayerScripts)
local player = game.Players.LocalPlayer
local frozen = false
-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")
-- Botão
local button = Instance.new("TextButton")
button.Parent = gui
button.Size = UDim2.new(0, 140, 0, 55)
button.Position = UDim2.new(0.5, -70, 0.8, 0)
button.Text = "DEPLOY"
button.TextScaled = true
button.TextColor3 = Color3.fromRGB(255,255,255)
button.BackgroundColor3 = Color3.fromRGB(90,90,90)
button.BorderSizePixel = 0
-- Arredondado
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = button
-- Arrastar botão
local dragging = false
local dragInput
local dragStart
local startPos
button.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = button.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
button.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
button.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end)
-- Função
button.MouseButton1Click:Connect(function()
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
frozen = not frozen
if frozen then
root.Anchored = true
button.Text = "DEPLOYING..."
-- Descer devagar por 2 segundos
task.spawn(function()
local startTime = tick()
while frozen and root.Parent and tick() - startTime < 2 do
root.CFrame = root.CFrame - Vector3.new(0, 0.02, 0)
task.wait(0.05)
end
if frozen then
button.Text = "UNDEPLOY"
end
end)
else
root.Anchored = false
button.Text = "DEPLOY"
end
end)
