From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postman: apply review suggestions
Date: Fri, 18 Mar 2022 10:44:36 +0000
Message-ID: <164697.patch.6149558dc22c@nixpkgs.nixlore.dev>
In-Reply-To: <164697@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697/commits/6149558dc22cbf48834d8bd6e686acabf705d8f5
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/development/web/postman/darwin.nix |  6 +--
 pkgs/development/web/postman/linux.nix  | 58 ++++++++++++++++++++-----
 2 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/web/postman/darwin.nix b/pkgs/development/web/postman/darwin.nix
index 73d2f9129892..0eef1b057538 100644
--- a/pkgs/development/web/postman/darwin.nix
+++ b/pkgs/development/web/postman/darwin.nix
@@ -4,7 +4,6 @@
 , pname
 , version
 , meta
-, ...
 }:
 
 let
@@ -19,12 +18,13 @@ let
       arch = "64";
       sha256 = "sha256-kTgbqGPgOn5dyjL/IMl3hg2+VUfB+jpPJsqXof8UL+c=";
     };
-  }."${stdenvNoCC.hostPlatform.system}";
+  }.${stdenvNoCC.hostPlatform.system}
+    or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
 in
 
 stdenvNoCC.mkDerivation {
-  inherit pname version;
+  inherit pname version meta;
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/osx_${dist.arch}";
diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
index bfd657b57bca..47e28e1d0f2a 100644
--- a/pkgs/development/web/postman/linux.nix
+++ b/pkgs/development/web/postman/linux.nix
@@ -1,9 +1,46 @@
-{ lib, stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
-, atk, at-spi2-atk, at-spi2-core, alsa-lib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3
-, freetype, fontconfig, nss, nspr, pango, udev, libuuid, libX11, libxcb, libXi
-, libXcursor, libXdamage, libXrandr, libXcomposite, libXext, libXfixes
-, libXrender, libXtst, libXScrnSaver, libxkbcommon, libdrm, mesa, xorg, pname
-, version, meta
+{ lib
+, stdenv
+, fetchurl
+, makeDesktopItem
+, wrapGAppsHook
+, atk
+, at-spi2-atk
+, at-spi2-core
+, alsa-lib
+, cairo
+, cups
+, dbus
+, expat
+, gdk-pixbuf
+, glib
+, gtk3
+, freetype
+, fontconfig
+, nss
+, nspr
+, pango
+, udev
+, libuuid
+, libX11
+, libxcb
+, libXi
+, libXcursor
+, libXdamage
+, libXrandr
+, libXcomposite
+, libXext
+, libXfixes
+, libXrender
+, libXtst
+, libXScrnSaver
+, libxkbcommon
+, libdrm
+, mesa
+, xorg
+, pname
+, version
+, meta
+, copyDesktopItems
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +52,6 @@ stdenv.mkDerivation rec {
     name = "${pname}.tar.gz";
   };
 
-  dontBuild = true; # nothing to build
   dontConfigure = true;
 
   desktopItem = makeDesktopItem {
@@ -66,10 +102,12 @@ stdenv.mkDerivation rec {
     xorg.libxshmfence
   ];
 
-  nativeBuildInputs = [ wrapGAppsHook ];
+  nativeBuildInputs = [ wrapGAppsHook copyDesktopItems ];
 
+  desktopItems = [ desktopItem ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/share/postman
     cp -R app/* $out/share/postman
     rm $out/share/postman/Postman
@@ -77,14 +115,12 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     ln -s $out/share/postman/postman $out/bin/postman
 
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
     iconRootDir=$out/share/icons
     iconSizeDir=$out/share/icons/hicolor/128x128/apps
     mkdir -p $iconSizeDir
     ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
     ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png
+    runHook postInstall
   '';
 
   postFixup = ''
