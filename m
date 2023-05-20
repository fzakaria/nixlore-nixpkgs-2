From: "Tomo" <68489118+tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discord-gamesdk: install header file
Date: Sat, 20 May 2023 07:20:39 +0000
Message-ID: <232962.patch.a63ad8fca6d6@nixpkgs.nixlore.dev>
In-Reply-To: <232962@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962/commits/a63ad8fca6d60b0b137f0b163d5d57187691c9d7
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This installs `c/discord_game_sdk.h` into $dev.
This also adds a new output for this header file.
---
 pkgs/development/libraries/discord-gamesdk/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
index 5e17d1788dab..86e1a70accde 100644
--- a/pkgs/development/libraries/discord-gamesdk/default.nix
+++ b/pkgs/development/libraries/discord-gamesdk/default.nix
@@ -14,9 +14,11 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
+  outputs = [ "out" "dev" ];
+
+  buildInputs = [ (stdenv.cc.cc.libgcc or null) ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
 
   installPhase =
     let
@@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
 
       install -Dm555 lib/${processor}/discord_game_sdk${sharedLibrary} $out/lib/discord_game_sdk${sharedLibrary}
 
+      install -Dm444 c/discord_game_sdk.h $dev/lib/include/discord_game_sdk.h
+
       runHook postInstall
     '';
 
