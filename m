From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Minor style modifications (nixpkgs-fmt)
Date: Fri, 05 Nov 2021 07:33:34 +0000
Message-ID: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/4ceb6608439a02d9256373c54eb8492ae531a89d
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bespokesynth/default.nix            | 100 +++++++++++-------
 1 file changed, 64 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 2c2be5d8172b..a5ef585969e6 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -1,13 +1,42 @@
-{ lib, stdenv, fetchFromGitHub, fetchzip
-, cmake, pkg-config, ninja, makeWrapper
-, libjack2, alsa-lib, alsa-tools, freetype, libusb1
-, libX11, libXrandr, libXinerama, libXext, libXcursor, libXScrnSaver, libGL
-, libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
-, gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
-, Cocoa, WebKit, CoreServices, CoreAudioKit
-# It is not allowed to distribute binaries with the VST2 SDK plugin without a license
-# (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
-# Read more in https://github.com/NixOS/nixpkgs/issues/145607
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchzip
+, cmake
+, pkg-config
+, ninja
+, makeWrapper
+, libjack2
+, alsa-lib
+, alsa-tools
+, freetype
+, libusb1
+, libX11
+, libXrandr
+, libXinerama
+, libXext
+, libXcursor
+, libXScrnSaver
+, libGL
+, libxcb
+, xcbutil
+, libxkbcommon
+, xcbutilkeysyms
+, xcb-util-cursor
+, gtk3
+, webkitgtk
+, python3
+, curl
+, pcre
+, mount
+, gnome
+, Cocoa
+, WebKit
+, CoreServices
+, CoreAudioKit
+  # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
+  # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
+  # Read more in https://github.com/NixOS/nixpkgs/issues/145607
 , enableVST2 ? false
 }:
 
@@ -16,8 +45,7 @@ let
   vst-sdk = stdenv.mkDerivation rec {
     name = "vstsdk3610_11_06_2018_build_37";
     src = fetchzip {
-      url =
-        "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
+      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
       sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
     };
     installPhase = ''
@@ -69,7 +97,6 @@ stdenv.mkDerivation rec {
     xcb-util-cursor
     pcre
     mount
-    patchelf
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     Cocoa
     WebKit
@@ -82,29 +109,30 @@ stdenv.mkDerivation rec {
     "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/"
   ]);
 
-  postInstall = if stdenv.hostPlatform.isDarwin then ''
-    mkdir -p $out/{Applications,bin}
-    mv Source/BespokeSynth_artefacts/${cmakeBuildType}/BespokeSynth.app $out/Applications/
-    # Symlinking confuses the resource finding about the actual location of the binary
-    # Resources are looked up relative to the executed file's location
-    makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
-  '' else ''
-    # Ensure zenity is available, or it won't be able to open new files.
-    # Ensure the python used for compilation is the same as the python used at run-time.
-    # jedi is also required for auto-completion.
-    # These X11 libs get dlopen'd, they cause visual bugs when unavailable.
-    wrapProgram $out/bin/BespokeSynth \
-      --prefix PATH : '${lib.makeBinPath [
-        gnome.zenity
-        (python3.withPackages (ps: with ps; [ jedi ]))
-      ]}' \
-      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [
-        libXrandr
-        libXinerama
-        libXcursor
-        libXScrnSaver
-      ]}'
-  '';
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then ''
+      mkdir -p $out/{Applications,bin}
+      mv Source/BespokeSynth_artefacts/${cmakeBuildType}/BespokeSynth.app $out/Applications/
+      # Symlinking confuses the resource finding about the actual location of the binary
+      # Resources are looked up relative to the executed file's location
+      makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
+    '' else ''
+      # Ensure zenity is available, or it won't be able to open new files.
+      # Ensure the python used for compilation is the same as the python used at run-time.
+      # jedi is also required for auto-completion.
+      # These X11 libs get dlopen'd, they cause visual bugs when unavailable.
+      wrapProgram $out/bin/BespokeSynth \
+        --prefix PATH : '${lib.makeBinPath [
+          gnome.zenity
+          (python3.withPackages (ps: with ps; [ jedi ]))
+        ]}' \
+        --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [
+          libXrandr
+          libXinerama
+          libXcursor
+          libXScrnSaver
+        ]}'
+    '';
 
   meta = with lib; {
     description =
