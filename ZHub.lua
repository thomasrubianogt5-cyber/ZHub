local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

--// Variables locales
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

--// Creación de la GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CustomGUI"
screenGui.Parent = player.PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 200, 0, 200)
mainFrame.Position = UDim2.new(0.5, -100, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
mainFrame.Parent = screenGui

--// Botón de cierre
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Position = UDim2.new(1, -20, 0, 0)
closeButton.Text = "X"
closeButton.BackgroundColor3 = Color3.new(1, 0, 0)
closeButton.Parent = mainFrame

closeButton.MouseButton1Click:Connect(function()
    screenGui.Enabled = false
end)

--// Botón de minimizar
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.new(0, 20, 0, 20)
minimizeButton.Position = UDim2.new(1, -40, 0, 0)
minimizeButton.Text = "-"
minimizeButton.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
minimizeButton.Parent = mainFrame

local floatingButton = Instance.new("ImageButton")
floatingButton.Size = UDim2.new(0, 30, 0, 30)
floatingButton.Position = UDim2.new(0.9, 0, 0.9, 0)
floatingButton.BackgroundTransparency = 0.5
floatingButton.Image = "rbxassetid://11644581963" -- Reemplaza con el ID de tu imagen
floatingButton.Visible = false
floatingButton.Draggable = true
floatingButton.Parent = screenGui

local isMinimized = false

minimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        -- Ocultar la GUI principal
        mainFrame:TweenPosition(
            UDim2.new(0.5, -100, 2, 0), -- Fuera de la pantalla
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.5,
            true
        )
        floatingButton.Visible = true
    else
        -- Mostrar la GUI principal
        mainFrame:TweenPosition(
            UDim2.new(0.5, -100, 0.5, -100), -- Posición original
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.5,
            true
        )
        floatingButton.Visible = false
    end
end)
