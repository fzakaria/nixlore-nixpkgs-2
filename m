From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Endless sky: 0.9.12 -> 0.9.14
Date: Mon, 08 Nov 2021 08:31:59 +0000
Message-ID: <145044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145044
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

upstream release of new version

###### Things done

@lheckemann I tried to update the version and compile but with both 0.9.13 and 0.9.14 I am getting the following error:

nix log /nix/store/jrgbv8sm0f9z6g5cnd14w02lcmrj03nr-endless-sky-0.9.14.drv
<pre>
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/pzkrkh632b2ms80bw1sy631n0vqj1b8y-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/1z4cljv1vfh5qr8dxnl879dwc39qfg3c-fixes.patch
patching file SConstruct
Hunk #1 succeeded at 157 (offset 102 lines).
patching file source/Files.cpp
Hunk #1 succeeded at 115 (offset 1 line).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 PREFIX=/nix/store/klyr90wbdpy19px6nhaijchgxh4ck946-endless-sky-0.9.14
scons: Reading SConscript files ...
scons: done reading SConscript files.
scons: Building targets ...
g++ -o build/release/main.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/main.cpp
g++ -o build/release/text/DisplayText.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/DisplayText.cpp
g++ -o build/release/text/Font.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/Font.cpp
g++ -o build/release/text/FontSet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/FontSet.cpp
g++ -o build/release/text/Format.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/Format.cpp
g++ -o build/release/text/Table.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/Table.cpp
g++ -o build/release/text/Utf8.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/Utf8.cpp
g++ -o build/release/text/WrappedText.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/text/WrappedText.cpp
g++ -o build/release/AI.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/AI.cpp
g++ -o build/release/Account.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Account.cpp
g++ -o build/release/Angle.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Angle.cpp
g++ -o build/release/Armament.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Armament.cpp
g++ -o build/release/AsteroidField.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/AsteroidField.cpp
g++ -o build/release/Audio.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Audio.cpp
g++ -o build/release/BankPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/BankPanel.cpp
g++ -o build/release/BatchDrawList.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/BatchDrawList.cpp
g++ -o build/release/BatchShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/BatchShader.cpp
g++ -o build/release/BoardingPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/BoardingPanel.cpp
g++ -o build/release/Body.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Body.cpp
g++ -o build/release/CaptureOdds.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/CaptureOdds.cpp
g++ -o build/release/CargoHold.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/CargoHold.cpp
g++ -o build/release/CollisionSet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/CollisionSet.cpp
g++ -o build/release/Color.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Color.cpp
g++ -o build/release/Command.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Command.cpp
g++ -o build/release/ConditionSet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ConditionSet.cpp
g++ -o build/release/Conversation.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Conversation.cpp
g++ -o build/release/ConversationPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ConversationPanel.cpp
g++ -o build/release/CoreStartData.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/CoreStartData.cpp
g++ -o build/release/DataFile.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/DataFile.cpp
g++ -o build/release/DataNode.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/DataNode.cpp
g++ -o build/release/DataWriter.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/DataWriter.cpp
g++ -o build/release/Date.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Date.cpp
g++ -o build/release/Depreciation.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Depreciation.cpp
g++ -o build/release/Dialog.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Dialog.cpp
g++ -o build/release/Dictionary.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Dictionary.cpp
g++ -o build/release/DistanceMap.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/DistanceMap.cpp
g++ -o build/release/DrawList.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/DrawList.cpp
g++ -o build/release/Effect.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Effect.cpp
g++ -o build/release/Engine.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Engine.cpp
g++ -o build/release/EscortDisplay.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/EscortDisplay.cpp
g++ -o build/release/File.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/File.cpp
g++ -o build/release/Files.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Files.cpp
g++ -o build/release/FillShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/FillShader.cpp
g++ -o build/release/Fleet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Fleet.cpp
g++ -o build/release/Flotsam.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Flotsam.cpp
g++ -o build/release/FogShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/FogShader.cpp
g++ -o build/release/FrameTimer.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/FrameTimer.cpp
g++ -o build/release/Galaxy.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Galaxy.cpp
g++ -o build/release/GameData.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/GameData.cpp
g++ -o build/release/GameEvent.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/GameEvent.cpp
g++ -o build/release/GameWindow.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/GameWindow.cpp
g++ -o build/release/Government.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Government.cpp
g++ -o build/release/HailPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/HailPanel.cpp
g++ -o build/release/Hardpoint.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Hardpoint.cpp
g++ -o build/release/Hazard.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Hazard.cpp
g++ -o build/release/HiringPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/HiringPanel.cpp
g++ -o build/release/ImageBuffer.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ImageBuffer.cpp
g++ -o build/release/ImageSet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ImageSet.cpp
g++ -o build/release/Information.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Information.cpp
g++ -o build/release/Interface.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Interface.cpp
g++ -o build/release/ItemInfoDisplay.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ItemInfoDisplay.cpp
g++ -o build/release/LineShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/LineShader.cpp
g++ -o build/release/LoadPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/LoadPanel.cpp
g++ -o build/release/LocationFilter.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/LocationFilter.cpp
g++ -o build/release/LogbookPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/LogbookPanel.cpp
g++ -o build/release/MainPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MainPanel.cpp
g++ -o build/release/MapDetailPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MapDetailPanel.cpp
g++ -o build/release/MapOutfitterPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MapOutfitterPanel.cpp
g++ -o build/release/MapPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MapPanel.cpp
g++ -o build/release/MapSalesPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MapSalesPanel.cpp
g++ -o build/release/MapShipyardPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MapShipyardPanel.cpp
g++ -o build/release/Mask.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Mask.cpp
g++ -o build/release/MenuPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MenuPanel.cpp
g++ -o build/release/Messages.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Messages.cpp
g++ -o build/release/Minable.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Minable.cpp
g++ -o build/release/Mission.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Mission.cpp
g++ -o build/release/MissionAction.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MissionAction.cpp
g++ -o build/release/MissionPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/MissionPanel.cpp
g++ -o build/release/Mortgage.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Mortgage.cpp
g++ -o build/release/Music.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Music.cpp
g++ -o build/release/NPC.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/NPC.cpp
g++ -o build/release/News.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/News.cpp
g++ -o build/release/Outfit.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Outfit.cpp
g++ -o build/release/OutfitInfoDisplay.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/OutfitInfoDisplay.cpp
g++ -o build/release/OutfitterPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/OutfitterPanel.cpp
g++ -o build/release/OutlineShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/OutlineShader.cpp
g++ -o build/release/Panel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Panel.cpp
g++ -o build/release/Person.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Person.cpp
g++ -o build/release/Personality.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Personality.cpp
g++ -o build/release/Phrase.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Phrase.cpp
g++ -o build/release/Planet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Planet.cpp
g++ -o build/release/PlanetLabel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PlanetLabel.cpp
g++ -o build/release/PlanetPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PlanetPanel.cpp
g++ -o build/release/PlayerInfo.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PlayerInfo.cpp
g++ -o build/release/PlayerInfoPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PlayerInfoPanel.cpp
g++ -o build/release/Point.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Point.cpp
g++ -o build/release/PointerShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PointerShader.cpp
g++ -o build/release/Politics.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Politics.cpp
g++ -o build/release/Preferences.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Preferences.cpp
g++ -o build/release/PreferencesPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/PreferencesPanel.cpp
g++ -o build/release/Projectile.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Projectile.cpp
g++ -o build/release/Radar.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Radar.cpp
g++ -o build/release/Random.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Random.cpp
g++ -o build/release/Rectangle.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Rectangle.cpp
g++ -o build/release/RingShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/RingShader.cpp
g++ -o build/release/SavedGame.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/SavedGame.cpp
g++ -o build/release/Screen.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Screen.cpp
g++ -o build/release/Shader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Shader.cpp
g++ -o build/release/Ship.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Ship.cpp
g++ -o build/release/ShipEvent.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ShipEvent.cpp
g++ -o build/release/ShipInfoDisplay.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ShipInfoDisplay.cpp
g++ -o build/release/ShipInfoPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ShipInfoPanel.cpp
g++ -o build/release/ShipyardPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ShipyardPanel.cpp
g++ -o build/release/ShopPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/ShopPanel.cpp
g++ -o build/release/Sound.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Sound.cpp
g++ -o build/release/SpaceportPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/SpaceportPanel.cpp
g++ -o build/release/Sprite.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Sprite.cpp
g++ -o build/release/SpriteQueue.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/SpriteQueue.cpp
g++ -o build/release/SpriteSet.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/SpriteSet.cpp
g++ -o build/release/SpriteShader.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/SpriteShader.cpp
g++ -o build/release/StarField.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/StarField.cpp
g++ -o build/release/StartConditions.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/StartConditions.cpp
g++ -o build/release/StartConditionsPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/StartConditionsPanel.cpp
g++ -o build/release/StellarObject.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/StellarObject.cpp
g++ -o build/release/System.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/System.cpp
g++ -o build/release/Test.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Test.cpp
g++ -o build/release/TestData.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/TestData.cpp
g++ -o build/release/Trade.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Trade.cpp
g++ -o build/release/TradingPanel.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/TradingPanel.cpp
g++ -o build/release/UI.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/UI.cpp
g++ -o build/release/Visual.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Visual.cpp
g++ -o build/release/Weapon.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Weapon.cpp
g++ -o build/release/Weather.o -c -std=c++11 -Wall -Werror -Wold-style-cast -O3 -flto source/Weather.cpp
ar rcs lib/release/libendless-sky.a build/release/text/DisplayText.o build/release/text/Font.o build/release/text/FontSet.o build/release/text/Format.o build/release/text/Table.o build/release/text/Utf8.o build/release/text/WrappedText.o build/release/AI.o build/release/Account.o build/release/Angle.o build/release/Armament.o build/release/AsteroidField.o build/release/Audio.o build/release/BankPanel.o build/release/BatchDrawList.o build/release/BatchShader.o build/release/BoardingPanel.o build/release/Body.o build/release/CaptureOdds.o build/release/CargoHold.o build/release/CollisionSet.o build/release/Color.o build/release/Command.o build/release/ConditionSet.o build/release/Conversation.o build/release/ConversationPanel.o build/release/CoreStartData.o build/release/DataFile.o build/release/DataNode.o build/release/DataWriter.o build/release/Date.o build/release/Depreciation.o build/release/Dialog.o build/release/Dictionary.o build/release/DistanceMap.o build/release/DrawList.o build/release/Effect.o build/release/Engine.o build/release/EscortDisplay.o build/release/File.o build/release/Files.o build/release/FillShader.o build/release/Fleet.o build/release/Flotsam.o build/release/FogShader.o build/release/FrameTimer.o build/release/Galaxy.o build/release/GameData.o build/release/GameEvent.o build/release/GameWindow.o build/release/Government.o build/release/HailPanel.o build/release/Hardpoint.o build/release/Hazard.o build/release/HiringPanel.o build/release/ImageBuffer.o build/release/ImageSet.o build/release/Information.o build/release/Interface.o build/release/ItemInfoDisplay.o build/release/LineShader.o build/release/LoadPanel.o build/release/LocationFilter.o build/release/LogbookPanel.o build/release/MainPanel.o build/release/MapDetailPanel.o build/release/MapOutfitterPanel.o build/release/MapPanel.o build/release/MapSalesPanel.o build/release/MapShipyardPanel.o build/release/Mask.o build/release/MenuPanel.o build/release/Messages.o build/release/Minable.o build/release/Mission.o build/release/MissionAction.o build/release/MissionPanel.o build/release/Mortgage.o build/release/Music.o build/release/NPC.o build/release/News.o build/release/Outfit.o build/release/OutfitInfoDisplay.o build/release/OutfitterPanel.o build/release/OutlineShader.o build/release/Panel.o build/release/Person.o build/release/Personality.o build/release/Phrase.o build/release/Planet.o build/release/PlanetLabel.o build/release/PlanetPanel.o build/release/PlayerInfo.o build/release/PlayerInfoPanel.o build/release/Point.o build/release/PointerShader.o build/release/Politics.o build/release/Preferences.o build/release/PreferencesPanel.o build/release/Projectile.o build/release/Radar.o build/release/Random.o build/release/Rectangle.o build/release/RingShader.o build/release/SavedGame.o build/release/Screen.o build/release/Shader.o build/release/Ship.o build/release/ShipEvent.o build/release/ShipInfoDisplay.o build/release/ShipInfoPanel.o build/release/ShipyardPanel.o build/release/ShopPanel.o build/release/Sound.o build/release/SpaceportPanel.o build/release/Sprite.o build/release/SpriteQueue.o build/release/SpriteSet.o build/release/SpriteShader.o build/release/StarField.o build/release/StartConditions.o build/release/StartConditionsPanel.o build/release/StellarObject.o build/release/System.o build/release/Test.o build/release/TestData.o build/release/Trade.o build/release/TradingPanel.o build/release/UI.o build/release/Visual.o build/release/Weapon.o build/release/Weather.o
ar: build/release/text/DisplayText.o: plugin needed to handle lto object
g++ -o endless-sky -O3 -flto build/release/main.o lib/release/libendless-sky.a -lSDL2 -lpng -ljpeg -lGL -lGLEW -lopenal -lpthread -lmad
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: /build/endless-sky.HQYng6.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0x28f): undefined reference to `DataFile::DataFile(std::istream&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a1): undefined reference to `DataFile::begin() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b3): undefined reference to `DataFile::end() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2fa): undefined reference to `DataNode::Token[abi:cxx11](int) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x31f): undefined reference to `Conversation::Load(DataNode const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x74b): undefined reference to `Conversation::Substitute(std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > > const&) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x168a): undefined reference to `GameData::BeginLoad(char const* const*)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x16a5): undefined reference to `GameData::Tests()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x1800): undefined reference to `Files::LogError(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x1958): undefined reference to `GameWindow::SDLVersions[abi:cxx11]()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x220c): undefined reference to `DataNode::DataNode(DataNode const*)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x226b): undefined reference to `Point::Point()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x237c): undefined reference to `PlayerInfo::LoadRecent()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x245b): undefined reference to `GameData::CheckReferences()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2465): undefined reference to `Preferences::Load()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x246a): undefined reference to `GameWindow::Init()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2483): undefined reference to `GameWindow::HasSwizzle()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x248e): undefined reference to `GameData::LoadShaders(bool)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2493): undefined reference to `GameWindow::Step()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2498): undefined reference to `GameData::Sources[abi:cxx11]()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x24a0): undefined reference to `Audio::Init(std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x253e): undefined reference to `MenuPanel::MenuPanel(PlayerInfo&, UI&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2557): undefined reference to `UI::Push(Panel*)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x256d): undefined reference to `Conversation::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x25a0): undefined reference to `ConversationPanel::ConversationPanel(PlayerInfo&, Conversation const&, System const*, std::shared_ptr<Ship> const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x25ab): undefined reference to `UI::Push(Panel*)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x25dc): undefined reference to `FrameTimer::FrameTimer(int, int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2679): undefined reference to `UI::IsDone() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x26c4): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x270e): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x274a): undefined reference to `UI::Handle(SDL_Event const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2799): undefined reference to `Command::Command(int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x27a4): undefined reference to `Command::FASTFORWARD'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x27b6): undefined reference to `Command::Has(Command) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x27e3): undefined reference to `Command::Command(int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x27ee): undefined reference to `Command::FULLSCREEN'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2800): undefined reference to `Command::Has(Command) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2829): undefined reference to `GameWindow::ToggleFullscreen()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2840): undefined reference to `UI::Quit()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x284a): undefined reference to `GameWindow::AdjustViewport()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2887): undefined reference to `Font::ShowUnderlines(bool)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x288f): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x28ac): undefined reference to `GameWindow::IsFullscreen()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x28f3): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x298c): undefined reference to `Preferences::Has(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x29d1): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x29e1): undefined reference to `UI::StepAll()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a02): undefined reference to `Test::Step(Test::Context&, UI&, UI&, PlayerInfo&) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a54): undefined reference to `FrameTimer::SetFrameRate(int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a59): undefined reference to `Audio::Step()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a61): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a6f): undefined reference to `UI::DrawAll()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a97): undefined reference to `Point::Point(double, double)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2a9c): undefined reference to `Screen::TopLeft()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2abb): undefined reference to `Point::operator+(Point const&) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2af4): undefined reference to `SpriteSet::Get(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b11): undefined reference to `SpriteShader::Draw(Sprite const*, Point const&, float, int, float)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b27): undefined reference to `GameWindow::Step()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b33): undefined reference to `FrameTimer::Wait()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b3b): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2b8b): undefined reference to `FrameTimer::SetFrameRate(int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2bcf): undefined reference to `PlayerInfo::AddPlayTime(std::chrono::duration<long, std::ratio<1l, 1000000000l> >)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2be7): undefined reference to `UI::Top() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2c1c): undefined reference to `PlayerInfo::GetPlanet() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2c29): undefined reference to `UI::CanSave() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2c5a): undefined reference to `GameWindow::IsMaximized()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2c78): undefined reference to `Preferences::Set(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2c92): undefined reference to `GameWindow::IsFullscreen()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2cb0): undefined reference to `Preferences::Set(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2cca): undefined reference to `GameWindow::Height()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2cd1): undefined reference to `GameWindow::Width()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2cda): undefined reference to `Screen::SetRaw(int, int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2cdf): undefined reference to `Preferences::Save()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2ce4): undefined reference to `Audio::Quit()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2ce9): undefined reference to `GameWindow::Quit()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2d18): undefined reference to `GameData::Tests()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2dd2): undefined reference to `Command::Command(int)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2ddd): undefined reference to `Command::MENU'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2def): undefined reference to `Command::Has(Command) const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2e03): undefined reference to `UI::IsEmpty() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2e24): undefined reference to `UI::Top() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2e30): undefined reference to `Panel::IsInterruptible() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2e95): undefined reference to `MenuPanel::MenuPanel(PlayerInfo&, UI&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2ee0): undefined reference to `UI::Push(std::shared_ptr<Panel> const&)'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x303b): undefined reference to `UI::Top() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x304a): undefined reference to `UI::Root() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x30a4): undefined reference to `PlayerInfo::Save() const'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x341c): undefined reference to `Audio::Quit()'
/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x3451): undefined reference to `GameWindow::ExitWithError(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool)'
collect2: error: ld returned 1 exit status
scons: *** [endless-sky] Error 1
scons: building terminated because of errors.
</pre>

Do you have ay idea how to fix this?

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145044
base-commit: 73fa2c6faa859a40fb7b63c3d43ff809ca41da3e
