From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] zsnes: Clean up derivation a bit
Date: Fri, 15 Apr 2022 20:55:00 +0000
Message-ID: <168830.patch.634734980599@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/63473498059906a1db9d4a3aa9962159f8680e74
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - pkg-config

 - parallel building
---
 pkgs/applications/emulators/zsnes/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
index afd04376c7c8..c8a9b5a2bee2 100644
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ b/pkgs/applications/emulators/zsnes/default.nix
@@ -1,5 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, nasm, SDL, zlib, libpng, ncurses, libGLU, libGL
-, makeDesktopItem }:
+{ lib, stdenv, fetchFromGitHub
+, nasm, pkg-config, autoreconfHook
+, SDL, zlib, libpng, ncurses, libGLU, libGL
+, makeDesktopItem
+}:
 
 let
   desktopItem = makeDesktopItem {
@@ -23,7 +26,7 @@ in stdenv.mkDerivation {
     sha256 = "1gy79d5wdaacph0cc1amw7mqm7i0716n6mvav16p1svi26iz193v";
   };
 
-  nativeBuildInputs = [ nasm ];
+  nativeBuildInputs = [ nasm pkg-config autoreconfHook ];
 
   buildInputs = [ SDL zlib libpng ncurses libGLU libGL ];
 
@@ -34,14 +37,19 @@ in stdenv.mkDerivation {
     done
   '';
 
-  preConfigure = ''
+  preAutoreconf = ''
     cd src
+  '';
+
+  preConfigure = ''
     sed -i "/^STRIP/d" configure
     sed -i "/\$STRIP/d" configure
   '';
 
   configureFlags = [ "--enable-release" ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     function installIcon () {
         mkdir -p $out/share/icons/hicolor/$1/apps/
