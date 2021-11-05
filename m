From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] bespokesynth: 1.0.999 -> 1.1.0
Date: Fri, 05 Nov 2021 07:33:25 +0000
Message-ID: <144708.patch.226ec9b62296@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/226ec9b62296ea295f86964bfebf4fa2a0ea2e5b
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index b612f8a1bf08..beea32af3e78 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -3,7 +3,7 @@
 , libjack2, alsa-lib, alsa-tools, freetype, libusb1
 , libX11, libXrandr, libXinerama, libXext, libXcursor, libGL
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
-, gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
+, gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf, utillinux
 , buildType ? "Release" # "Debug", or "Release"
 # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
 # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bespokesynth";
-  version = "1.0.999";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "BespokeSynth";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Lu9f2Qou/nL/atAIdEgyEI9tLKkf2FNtUSLJ4d9dfgI=";
+    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
     fetchSubmodules = true;
   };
 
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     pcre
     mount
     patchelf
+    utillinux
   ];
 
   # Ensure zenity is available, or it won't be able to open new files.
