From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 9.1.4 -> 9.2.0
Date: Mon, 29 Nov 2021 12:35:33 +0000
Message-ID: <147845.patch.9608b99aa4e4@nixpkgs.nixlore.dev>
In-Reply-To: <147845@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845/commits/9608b99aa4e4d78013da5fcfd45d67c6fee8e6b7
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: change meta.homepage to the referred site
feat: add preInstall and postInstall hooks in the installPhase
---
 pkgs/development/web/postman/default.nix | 51 ++++++++++++++++++++----
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 77f2bddbf1e1..c0069456e33e 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -1,17 +1,50 @@
-{ lib, stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
-, atk, at-spi2-atk, at-spi2-core, alsa-lib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3
-, freetype, fontconfig, nss, nspr, pango, udev, libuuid, libX11, libxcb, libXi
-, libXcursor, libXdamage, libXrandr, libXcomposite, libXext, libXfixes
-, libXrender, libXtst, libXScrnSaver, libxkbcommon, libdrm, mesa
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
 }:
 
 stdenv.mkDerivation rec {
   pname = "postman";
-  version = "9.1.4";
+  version = "9.2.0";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "bUhJ1vbesTibXF8rZuVWd5EY8uBbGaYGEbPKSXAVAsE=";
+    sha256 = "CHZJ1LgWSRhZQM1CVG5AOnNTHLwrnu/EYaTlhvsDK9U=";
     name = "${pname}.tar.gz";
   };
 
@@ -69,6 +102,7 @@ stdenv.mkDerivation rec {
 
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/share/postman
     cp -R app/* $out/share/postman
     rm $out/share/postman/Postman
@@ -84,6 +118,7 @@ stdenv.mkDerivation rec {
     mkdir -p $iconSizeDir
     ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
     ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png
+    runHook postInstall
   '';
 
   postFixup = ''
@@ -97,7 +132,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://www.getpostman.com";
+    homepage = "https://www.postman.com/";
     description = "API Development Environment";
     license = licenses.postman;
     platforms = [ "x86_64-linux" ];
