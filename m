From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] lightworks: 2022.1.1 -> 2023.1
Date: Fri, 01 Sep 2023 14:29:33 +0000
Message-ID: <252789.patch.8c1e87bee2ad@nixpkgs.nixlore.dev>
In-Reply-To: <252789@nixpkgs.nixlore.dev>
References: <252789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252789/commits/8c1e87bee2adedb3c7c6424b28a78b54ca2ae4fb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lightworks: fix whitespace
---
 pkgs/applications/video/lightworks/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
index fab7d8a443522..f08b014273c03 100644
--- a/pkgs/applications/video/lightworks/default.nix
+++ b/pkgs/applications/video/lightworks/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, dpkg, makeWrapper, buildFHSEnv
 , gtk3, gdk-pixbuf, cairo, libjpeg_original, glib, pango, libGLU
-, libGL, nvidia_cg_toolkit, zlib, openssl, libuuid , alsa-lib, udev, libjack2
+, libGL, nvidia_cg_toolkit, zlib, openssl, libuuid
+, alsa-lib, udev, libjack2, freetype, libva, libvdpau
 }:
 let
   fullPath = lib.makeLibraryPath [
@@ -20,18 +21,21 @@ let
     alsa-lib
     libjack2
     udev
+    freetype
+    libva
+    libvdpau
   ];
 
   lightworks = stdenv.mkDerivation rec {
-    version = "2022.1.1";
-    rev = "132926";
+    version = "2023.1";
+    rev = "141770";
     pname = "lightworks";
 
     src =
       if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
           url = "https://cdn.lwks.com/releases/${version}/lightworks_${version}_r${rev}.deb";
-          sha256 = "sha256-f2lxfv0sFESpDnINDKlfVcR0pySAueMeOMbkgBWzz7Q=";
+          sha256 = "sha256-QRbghrZQbprl2wUBKNMJVBeW0Ek6nWvo4006jyPYIBg=";
         }
       else throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
 
@@ -87,7 +91,7 @@ in buildFHSEnv {
     homepage = "https://www.lwks.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ antonxy vojta001 ];
+    maintainers = with lib.maintainers; [ antonxy vojta001 kashw2 ];
     platforms = [ "x86_64-linux" ];
   };
 }
