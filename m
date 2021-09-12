From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eduke32: improve xdg desktop file
Date: Sun, 12 Sep 2021 13:15:22 +0000
Message-ID: <137527.patch.29516f6504c6@nixpkgs.nixlore.dev>
In-Reply-To: <137527@nixpkgs.nixlore.dev>
References: <137527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137527/commits/29516f6504c66e700a41320403de4614247e76f0
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eduke32/default.nix | 44 +++++++++++++++++++---------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
index c34922349612..c29e39644643 100644
--- a/pkgs/games/eduke32/default.nix
+++ b/pkgs/games/eduke32/default.nix
@@ -1,19 +1,11 @@
-{ lib, stdenv, fetchurl, makeWrapper, pkg-config, nasm, makeDesktopItem
+{ lib, stdenv, fetchurl, pkg-config, nasm
 , alsa-lib, flac, gtk2, libvorbis, libvpx, libGLU, libGL
 , SDL2, SDL2_mixer
+, copyDesktopItems, makeDesktopItem, imagemagick
 , AGL, Cocoa, GLUT, OpenGL
 }:
 
 let
-  desktopItem = makeDesktopItem {
-    name = "eduke32";
-    exec = "@out@/bin/${wrapper}";
-    comment = "Duke Nukem 3D port";
-    desktopName = "Enhanced Duke Nukem 3D";
-    genericName = "Duke Nukem 3D port";
-    categories = "Game;";
-  };
-
   wrapper = "eduke32-wrapper";
 
 in stdenv.mkDerivation rec {
@@ -45,8 +37,13 @@ in stdenv.mkDerivation rec {
     OpenGL
   ];
 
-  nativeBuildInputs = [ makeWrapper pkg-config ]
-    ++ lib.optional (stdenv.hostPlatform.system == "i686-linux") nasm;
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ lib.optionals stdenv.isLinux [
+    copyDesktopItems
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
+    nasm
+  ];
 
   postPatch = lib.optionalString stdenv.isLinux ''
     substituteInPlace source/build/src/glbuild.cpp \
@@ -74,13 +71,8 @@ in stdenv.mkDerivation rec {
 
     install -Dm755 -t $out/bin eduke32 mapster32
   '' + lib.optionalString stdenv.isLinux ''
-    makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
-      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-      --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
-
-    cp -rv ${desktopItem}/share $out
-    substituteInPlace $out/share/applications/eduke32.desktop \
-      --subst-var out
+    # TODO: grab icon from somewhere
+    #$out/share/icons/pixmaps/eduke32.png
   '' + lib.optionalString stdenv.isDarwin ''
     mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
     mkdir -p $out/Applications/Mapster32.app/Contents/MacOS
@@ -94,6 +86,20 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "EDuke32";
+      desktopName = "EDuke32";
+      comment = "Advanced Duke Nukem 3D engine";
+      exec = "eduke32";
+      icon = "eduke32";
+      categories = "Game;Shooter;";
+      terminal = false;
+      startupNotify = false;
+    })
+    # TODO: desktop item for Mapster32
+  ];
+
   meta = with lib; {
     description = "Enhanched port of Duke Nukem 3D for various platforms";
     homepage = "http://eduke32.com";
