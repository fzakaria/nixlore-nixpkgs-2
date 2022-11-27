From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] mygui: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:08 +0000
Message-ID: <203342.patch.6508721d446e@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/6508721d446ee9aa68beaa9679b3aba4dad60abc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mygui/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mygui/default.nix b/pkgs/development/libraries/mygui/default.nix
index 740c1fec8834..80e9311494e6 100644
--- a/pkgs/development/libraries/mygui/default.nix
+++ b/pkgs/development/libraries/mygui/default.nix
@@ -1,5 +1,6 @@
-{  lib, stdenv, fetchFromGitHub, libX11, cmake, ois, freetype, libuuid,
-   boost, pkg-config, withOgre ? false, ogre ? null, libGL, libGLU ? null } :
+{ lib, stdenv, fetchFromGitHub, libX11, cmake, ois, freetype, libuuid
+, boost, pkg-config, withOgre ? false, ogre, libGL, libGLU
+} :
 
 let
   renderSystem = if withOgre then "3" else "4";
@@ -26,5 +27,6 @@ in stdenv.mkDerivation rec {
     description = "Library for creating GUIs for games and 3D applications";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
   };
 }
