From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: init at 2024-03-05
Date: Tue, 11 Oct 2022 18:00:30 +0000
Message-ID: <195556.patch.e5a4053fac9a@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556/commits/e5a4053fac9ab64aafae4dacfc364ab039c2fa3c
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <christoph.neidahl@gmail.com>
---
 pkgs/by-name/vi/vita3k/package.nix            | 90 +++++++++++++++++++
 .../patches/external/CMakeLists.txt.patch     | 58 ++++++++++++
 2 files changed, 148 insertions(+)
 create mode 100644 pkgs/by-name/vi/vita3k/package.nix
 create mode 100644 pkgs/by-name/vi/vita3k/patches/external/CMakeLists.txt.patch

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
new file mode 100644
index 000000000000..7ab107e6a500
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -0,0 +1,90 @@
+{ stdenv
+, clangStdenv
+, lib
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+, cmake
+, ninja
+, openssl
+, pkg-config
+, boost
+, python3
+, SDL2
+, dbus
+, zlib
+, curl
+, discord-rpc
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "vita3k";
+  version = "unstable-2024-03-05";
+
+  src = fetchFromGitHub {
+    owner = "Vita3K";
+    repo = "Vita3K";
+    rev = "22595c5060298e246bbef02eb70d32752259ee09";
+    fetchSubmodules = true;
+    hash = "sha256-/3oDBVCEO2Fv6f5S1Sc+iXmc+h4M5yhoz1ewuwzjiWA=";
+  };
+
+  patches = [ ./patches/external/CMakeLists.txt.patch ];
+  postPatch = ''
+    # Don't force the need for a static boost
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(Boost_USE_STATIC_LIBS ON)' 'set(Boost_USE_STATIC_LIBS OFF)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    openssl
+    boost
+    python3
+    SDL2
+    dbus
+    zlib
+    curl
+    discord-rpc
+  ];
+
+  # This thrashes ir/opt/* source code paths in external/dynarmic/src/dynarmic/CMakeLists.txt
+  dontFixCmake = true;
+
+  cmakeFlags = [
+    "-DUSE_VITA3K_UPDATE=OFF" # updates via nix
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp -r bin $out/lib/${pname}
+    ln -s $out/{lib/${pname},bin}/Vita3K
+    install -Dm644 ../data/image/icon.png $out/share/icons/hicolor/128x128/apps/${pname}.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Vita3K";
+      exec = "Vita3K";
+      icon = pname;
+    })
+  ];
+
+  meta = with lib; {
+    description = "Experimental PlayStation Vita emulator";
+    homepage = "https://vita3k.org/";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/by-name/vi/vita3k/patches/external/CMakeLists.txt.patch b/pkgs/by-name/vi/vita3k/patches/external/CMakeLists.txt.patch
new file mode 100644
index 000000000000..603052237246
--- /dev/null
+++ b/pkgs/by-name/vi/vita3k/patches/external/CMakeLists.txt.patch
@@ -0,0 +1,58 @@
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index 50dc2f07..4d3b1929 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -160,51 +160,8 @@ option(YAML_CPP_BUILD_CONTRIB "Enable contrib stuff in library" OFF)
+ add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
+ 
+ if(USE_DISCORD_RICH_PRESENCE)
+-	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/discord_game_sdk.zip")
+-		message(STATUS "Downloading discord gamesdk...")
+-		file(DOWNLOAD https://dl-game-sdk.discordapp.net/latest/discord_game_sdk.zip
+-			"${CMAKE_BINARY_DIR}/external/discord_game_sdk.zip" SHOW_PROGRESS)
+-	endif()
+-endif()
+-
+-if(USE_DISCORD_RICH_PRESENCE)
+-	if(NOT EXISTS "${CMAKE_BINARY_DIR}/external/discord_game_sdk")
+-		file(MAKE_DIRECTORY "${CMAKE_BINARY_DIR}/external/discord_game_sdk")
+-		execute_process(COMMAND ${CMAKE_COMMAND} -E tar xf "${CMAKE_BINARY_DIR}/external/discord_game_sdk.zip"
+-			WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/external/discord_game_sdk")
+-		file(RENAME "${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/x86_64/discord_game_sdk.so"
+-			"${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/x86_64/libdiscord_game_sdk.so")
+-	endif()
+-
+-	add_library(discord-rpc STATIC
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/achievement_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/activity_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/application_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/core.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/image_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/lobby_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/network_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/overlay_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/relationship_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/storage_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/store_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/types.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/user_manager.cpp
+-		${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp/voice_manager.cpp)
+-
+-	if(APPLE)
+-		if(ARCHITECTURE STREQUAL "x86_64")
+-			target_link_libraries(discord-rpc PUBLIC "${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/x86_64/discord_game_sdk.dylib")
+-		else()
+-			target_link_libraries(discord-rpc PUBLIC "${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/aarch64/discord_game_sdk.dylib")
+-		endif()
+-	elseif(WIN32)
+-		target_link_libraries(discord-rpc PUBLIC "${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/x86_64/discord_game_sdk.dll.lib")
+-	elseif(UNIX)
+-		target_link_libraries(discord-rpc PUBLIC "${CMAKE_BINARY_DIR}/external/discord_game_sdk/lib/x86_64/libdiscord_game_sdk.so")
+-	endif()
+-
+-	target_include_directories(discord-rpc PUBLIC "${CMAKE_BINARY_DIR}/external/discord_game_sdk/cpp")
++	add_library(discord-rpc SHARED IMPORTED libdiscord-rpc.so)
++	target_link_libraries(discord-rpc PUBLIC)
+ endif()
+ 
+ option(BUILD_EXTERNAL "Build external dependencies in /External" OFF)
