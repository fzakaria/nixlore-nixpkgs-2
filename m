From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] bespokesynth: Fix missing libs
Date: Fri, 05 Nov 2021 07:33:31 +0000
Message-ID: <144708.patch.f41a096819c0@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/f41a096819c013a6e43291a055dea186fd78c9bf
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/bespokesynth/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 1b8ca301df0b..e9f8db1e48d0 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, fetchzip
 , cmake, pkg-config, ninja, makeWrapper
 , libjack2, alsa-lib, alsa-tools, freetype, libusb1
-, libX11, libXrandr, libXinerama, libXext, libXcursor, libGL
+, libX11, libXrandr, libXinerama, libXext, libXcursor, libXScrnSaver, libGL
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
 , gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
 , Cocoa, WebKit, CoreServices, CoreAudioKit
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
     libXinerama
     libXext
     libXcursor
+    libXScrnSaver
     curl
     gtk3
     webkitgtk
@@ -91,12 +92,18 @@ stdenv.mkDerivation rec {
     # Ensure zenity is available, or it won't be able to open new files.
     # Ensure the python used for compilation is the same as the python used at run-time.
     # jedi is also required for auto-completion.
-    wrapProgram $out/bin/BespokeSynth --prefix PATH : '${
-      lib.makeBinPath [
+    # These X11 libs get dlopen'd, they cause visual bugs when unavailable.
+    wrapProgram $out/bin/BespokeSynth \
+      --prefix PATH : '${lib.makeBinPath [
         gnome.zenity
         (python3.withPackages (ps: with ps; [ jedi ]))
-      ]
-    }'
+      ]}' \
+      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [
+        libXrandr
+        libXinerama
+        libXcursor
+        libXScrnSaver
+      ]}'
   '';
 
   meta = with lib; {
