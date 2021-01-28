From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: add desktop item
Date: Thu, 28 Jan 2021 20:12:23 +0000
Message-ID: <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
In-Reply-To: <111042@nixpkgs.nixlore.dev>
References: <111042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111042/commits/540b8ee6dc647779aadc8c6cc67c8845972fe70a
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vcv-rack/default.nix | 32 ++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
index c7e24b926c09..d49febcddbd9 100644
--- a/pkgs/applications/audio/vcv-rack/default.nix
+++ b/pkgs/applications/audio/vcv-rack/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, makeWrapper, fetchzip, fetchFromGitHub, pkg-config
 , alsaLib, curl, glew, glfw, gtk2-x11, jansson, libjack2, libXext, libXi
-, libzip, rtaudio, rtmidi, speex, libsamplerate }:
+, libzip, rtaudio, rtmidi, speex, libsamplerate, copyDesktopItems, imagemagick
+, libicns, makeDesktopItem }:
 
 let
   # The package repo vendors some of the package dependencies as submodules.
@@ -40,6 +41,18 @@ with lib; stdenv.mkDerivation rec {
   pname = "VCV-Rack";
   version = "1.1.6";
 
+  desktopItems = [ (makeDesktopItem {
+    type = "Application";
+    name = pname;
+    desktopName = "VCV Rack";
+    genericName = "Eurorack simulator";
+    comment = "Create music by patching together virtual synthesizer modules";
+    exec = "Rack";
+    icon = "Rack";
+    categories = "AudioVideo;AudioVideoEditing;Audio;";
+    extraEntries = "Keywords=music;";
+  }) ];
+
   src = fetchFromGitHub {
     owner = "VCVRack";
     repo = "Rack";
@@ -74,7 +87,8 @@ with lib; stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ makeWrapper pkg-config ];
+  nativeBuildInputs = [ copyDesktopItems imagemagick libicns makeWrapper pkg-config ];
+
   buildInputs = [ alsaLib curl glew glfw gtk2-x11 jansson libjack2 libsamplerate libzip rtaudio rtmidi speex ];
 
   buildFlags = [ "Rack" ];
@@ -87,6 +101,20 @@ with lib; stdenv.mkDerivation rec {
 
     # Override the default global resource file directory
     wrapProgram $out/bin/Rack --add-flags "-s $out/share/vcv-rack"
+
+    # Extract pngs from the Apple icon image and create
+    # the missing ones from the 1024x1024 image.
+    icns2png --extract icon.icns
+    for size in 16 24 32 48 64 128 256 512 1024; do
+      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
+      if [ ! -e icon_"$size"x"$size"x32.png ]
+      then
+        convert -resize "$size"x"$size" icon_1024x1024x32.png icon_"$size"x"$size"x32.png
+      fi
+      install -Dm644 icon_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/Rack.png
+    done;
+
+    copyDesktopItems
   '';
 
   meta = with lib; {
