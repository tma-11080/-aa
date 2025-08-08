-- Minecraft Font Renderer for Roblox Executor
-- FONT IMAGE URL: uploaded by user
local FONT_IMAGE_URL = "rbxassetid://129317187222536"

local FONT_MAP = return {
  ["A"] = {x=0, y=0, w=32, h=32},
  ["B"] = {x=32, y=0, w=32, h=32},
  ["C"] = {x=64, y=0, w=32, h=32},
  ["D"] = {x=96, y=0, w=32, h=32},
  ["E"] = {x=128, y=0, w=32, h=32},
  ["F"] = {x=160, y=0, w=32, h=32},
  ["G"] = {x=192, y=0, w=32, h=32},
  ["H"] = {x=224, y=0, w=32, h=32},
  ["I"] = {x=256, y=0, w=32, h=32},
  ["J"] = {x=288, y=0, w=32, h=32},
  ["K"] = {x=320, y=0, w=32, h=32},
  ["L"] = {x=352, y=0, w=32, h=32},
  ["M"] = {x=384, y=0, w=32, h=32},
  ["N"] = {x=416, y=0, w=32, h=32},
  ["O"] = {x=448, y=0, w=32, h=32},
  ["P"] = {x=480, y=0, w=32, h=32},
  ["Q"] = {x=512, y=0, w=32, h=32},
  ["R"] = {x=0, y=32, w=32, h=32},
  ["S"] = {x=32, y=32, w=32, h=32},
  ["T"] = {x=64, y=32, w=32, h=32},
  ["U"] = {x=96, y=32, w=32, h=32},
  ["V"] = {x=128, y=32, w=32, h=32},
  ["W"] = {x=160, y=32, w=32, h=32},
  ["X"] = {x=192, y=32, w=32, h=32},
  ["Y"] = {x=224, y=32, w=32, h=32},
  ["Z"] = {x=256, y=32, w=32, h=32},
  ["a"] = {x=288, y=32, w=32, h=32},
  ["b"] = {x=320, y=32, w=32, h=32},
  ["c"] = {x=352, y=32, w=32, h=32},
  ["d"] = {x=384, y=32, w=32, h=32},
  ["e"] = {x=416, y=32, w=32, h=32},
  ["f"] = {x=448, y=32, w=32, h=32},
  ["g"] = {x=0, y=64, w=32, h=32},
  ["h"] = {x=32, y=64, w=32, h=32},
  ["i"] = {x=64, y=64, w=32, h=32},
  ["j"] = {x=96, y=64, w=32, h=32},
  ["k"] = {x=128, y=64, w=32, h=32},
  ["l"] = {x=160, y=64, w=32, h=32},
  ["m"] = {x=192, y=64, w=32, h=32},
  ["n"] = {x=224, y=64, w=32, h=32},
  ["o"] = {x=256, y=64, w=32, h=32},
  ["p"] = {x=288, y=64, w=32, h=32},
  ["q"] = {x=320, y=64, w=32, h=32},
  ["r"] = {x=352, y=64, w=32, h=32},
  ["s"] = {x=384, y=64, w=32, h=32},
  ["t"] = {x=416, y=64, w=32, h=32},
  ["u"] = {x=448, y=64, w=32, h=32},
  ["v"] = {x=480, y=64, w=32, h=32},
  ["w"] = {x=0, y=96, w=32, h=32},
  ["x"] = {x=32, y=96, w=32, h=32},
  ["y"] = {x=64, y=96, w=32, h=32},
  ["z"] = {x=96, y=96, w=32, h=32},
  ["0"] = {x=128, y=96, w=32, h=32},
  ["1"] = {x=160, y=96, w=32, h=32},
  ["2"] = {x=192, y=96, w=32, h=32},
  ["3"] = {x=224, y=96, w=32, h=32},
  ["4"] = {x=256, y=96, w=32, h=32},
  ["5"] = {x=288, y=96, w=32, h=32},
  ["6"] = {x=320, y=96, w=32, h=32},
  ["7"] = {x=352, y=96, w=32, h=32},
  ["8"] = {x=384, y=96, w=32, h=32},
  ["9"] = {x=416, y=96, w=32, h=32},
  ["!"] = {x=448, y=96, w=32, h=32},
  ["?"] = {x=480, y=96, w=32, h=32},
  [":"] = {x=64, y=128, w=32, h=32},
  [";"] = {x=96, y=128, w=32, h=32},
  ["\""] = {x=128, y=128, w=32, h=32},
  ["("] = {x=160, y=128, w=32, h=32},
  [")"] = {x=192, y=128, w=32, h=32},
  ["["] = {x=224, y=128, w=32, h=32},
  ["]"] = {x=256, y=128, w=32, h=32},
  ["{"] = {x=288, y=128, w=32, h=32},
  ["}"] = {x=320, y=128, w=32, h=32},
  ["+"] = {x=352, y=128, w=32, h=32},
  ["="] = {x=384, y=128, w=32, h=32},
  ["-"] = {x=416, y=128, w=32, h=32},
  ["/"] = {x=0, y=160, w=32, h=32},
  ["\\"] = {x=32, y=160, w=32, h=32},
}

local function drawText(parent, text, position)
    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1
    frame.Position = UDim2.new(0, position.X, 0, position.Y)
    frame.Size = UDim2.new(0, 0, 0, 0)
    frame.Name = "MinecraftFontText"
    frame.Parent = parent

    local xOffset = 0
    for i = 1, #text do
        local char = text:sub(i, i)
        local charData = FONT_MAP[char]
        if charData then
            local img = Instance.new("ImageLabel")
            img.BackgroundTransparency = 1
            img.Image = FONT_IMAGE_URL
            img.ImageRectOffset = Vector2.new(charData.x, charData.y)
            img.ImageRectSize = Vector2.new(charData.w, charData.h)
            img.Size = UDim2.new(0, charData.w, 0, charData.h)
            img.Position = UDim2.new(0, xOffset, 0, 0)
            img.Parent = frame
            xOffset = xOffset + charData.w
        end
    end

    frame.Size = UDim2.new(0, xOffset, 0, 32)
    return frame
end

-- 実行例（プレイヤーの画面に表示）
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

drawText(gui, "Hello, Minecraft!", Vector2.new(100, 100))
