From: "Thomas Churchman" <thomas@kepow.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Wed, 17 Mar 2021 10:37:40 +0000
Message-ID: <116608.patch.0dd97c4c3eb0@nixpkgs.nixlore.dev>
In-Reply-To: <116608@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608/commits/0dd97c4c3eb0b862d5c7a7505aad463fa2d44f5a
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/distrho/default.nix | 29 +++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
index a217e4709548..d70143c86775 100644
--- a/pkgs/applications/audio/distrho/default.nix
+++ b/pkgs/applications/audio/distrho/default.nix
@@ -1,6 +1,8 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , alsaLib
 , fetchFromGitHub
+, fftwFloat
 , freetype
 , libGL
 , libX11
@@ -12,20 +14,24 @@
 , pkg-config
 }:
 
+let rpathLibs = [
+  fftwFloat
+];
+in
 stdenv.mkDerivation rec {
   pname = "distrho-ports";
-  version = "2020-07-14";
+  version = "2021-03-15";
 
   src = fetchFromGitHub {
     owner = "DISTRHO";
     repo = "DISTRHO-Ports";
     rev = version;
-    sha256 = "03ji41i6dpknws1vjwfxnl8c8bgisv2ng8xa4vqy2473k7wgdw4v";
+    sha256 = "00fgqwayd20akww3n2imyqscmyrjyc9jj0ar13k9dhpaxqk2jxbf";
   };
 
   nativeBuildInputs = [ pkg-config meson ninja ];
 
-  buildInputs = [
+  buildInputs = rpathLibs ++ [
     alsaLib
     freetype
     libGL
@@ -35,6 +41,16 @@ stdenv.mkDerivation rec {
     libXrender
   ];
 
+  postFixup = ''
+    for file in \
+      "$out/lib/lv2/vitalium.lv2/vitalium.so" \
+      "$out/lib/vst/vitalium.so" \
+      "$out/lib/vst3/vitalium.vst3/Contents/x86_64-linux/vitalium.so"
+    do
+      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $file)" $file
+    done
+  '';
+
   meta = with lib; {
     homepage = "http://distrho.sourceforge.net/ports";
     description = "Linux audio plugins and LV2 ports";
@@ -42,6 +58,7 @@ stdenv.mkDerivation rec {
       Includes:
         arctican-function
         arctican-pilgrim
+        CHOW
         dexed
         drowaudio-distortion
         drowaudio-distortionshaper
@@ -61,6 +78,7 @@ stdenv.mkDerivation rec {
         pitchedDelay
         refine
         stereosourceseparation
+        Swanky Amp
         tal-dub-3
         tal-filter
         tal-filter-2
@@ -71,9 +89,10 @@ stdenv.mkDerivation rec {
         tal-vocoder-2
         temper
         vex
+        vitalium
         wolpertinger
     '';
-    license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
+    license = with licenses; [ gpl2Only gpl2Plus gpl3Only gpl3Plus lgpl2Only lgpl3Only mit ];
     maintainers = [ maintainers.goibhniu ];
     platforms = [ "x86_64-linux" ];
   };
