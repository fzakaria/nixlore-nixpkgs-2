From: "Vir Chaudhury" <virchau13@hexular.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: add stdenv.cc.cc.lib to GAME_LIBRARY_PATH
Date: Wed, 13 Jul 2022 23:44:45 +0000
Message-ID: <181416.patch.050161d39c35@nixpkgs.nixlore.dev>
In-Reply-To: <181416@nixpkgs.nixlore.dev>
References: <181416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181416/commits/050161d39c35e55c4b59ad8b71a60f10dff301fc
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Minecraft mods (like DiscordRichPresence) require libstdc++.
This commit adds stdenv.cc.cc.lib to $GAME_LIBRARY_PATH so that these
mods function correctly.
---
 pkgs/games/polymc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 2fa5ce7cf06f..c28542390039 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
       libGL
       glfw
       openal
+      stdenv.cc.cc.lib
     ];
   in ''
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
