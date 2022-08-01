From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: use LD_LIBRARY_PATH, not GAME_LIBRARY_PATH
Date: Mon, 01 Aug 2022 17:08:47 +0000
Message-ID: <184604.patch.ce162ecf4bee@nixpkgs.nixlore.dev>
In-Reply-To: <184604@nixpkgs.nixlore.dev>
References: <184604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184604/commits/ce162ecf4bee6a7fe83f698197d53924d3d94f71
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.4.0, PolyMC simply uses LD_LIBRARY_PATH, rather than a custom
GAME_LIBRARY_PATH variable.

This change was made in PolyMC/PolyMC#893, which also fixes the in-tree
Nix wrapper script to match. NixOS/nixpkgs#182621 updated our PolyMC to
1.4.0, but did not port the wrapper changes along.

The lack of LD_LIBRARY_PATH causes libpulse to be unavailable,
causing the sound issues observed in NixOS/nixpkgs#184189.

Change-Id: I4042f774c1fc804609dbaa3f4206ca0dd8ab20b3
---
 pkgs/games/polymc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 134e54c0939b..e2ceec0e970b 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   in ''
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
     wrapQtApp $out/bin/polymc \
-      --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
+      --set LD_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
       --prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks} \
       --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
   '';
