From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yuzu-{mainline,ea}: {1245,2945} -> {1390,3493}
Date: Sun, 02 Apr 2023 10:16:07 +0000
Message-ID: <224348.patch.4fad86276ff8@nixpkgs.nixlore.dev>
In-Reply-To: <224348@nixpkgs.nixlore.dev>
References: <224348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224348/commits/4fad86276ff84a13d279561d0a653c335df2b540
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/default.nix | 14 +++++++-------
 pkgs/applications/emulators/yuzu/generic.nix | 10 ++++++----
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
index 8dae647b89d6..414db8e1667b 100644
--- a/pkgs/applications/emulators/yuzu/default.nix
+++ b/pkgs/applications/emulators/yuzu/default.nix
@@ -5,23 +5,23 @@
 }:
 
 let
-  # Mirror of https://api.yuzu-emu.org/gamedb, last updated 2022-08-13
+  # Mirror of https://api.yuzu-emu.org/gamedb, last updated 2023-04-01
   # Please make sure to update this when updating yuzu!
   compat-list = fetchurl {
     name = "yuzu-compat-list";
-    url = "https://raw.githubusercontent.com/flathub/org.yuzu_emu.yuzu/d83401d2ee3fd5e1922e31baed1f3bdb1c0f036c/compatibility_list.json";
-    sha256 = "sha256-anOmO7NscHDsQxT03+YbJEyBkXjhcSVGgKpDwt//GHw=";
+    url = "https://raw.githubusercontent.com/flathub/org.yuzu_emu.yuzu/43eab3333a82fe54916afa7f418161bdf751a5ad/compatibility_list.json";
+    sha256 = "sha256-AVL7wEqEnjfTVxfF8Nd2Cm7cD9WvFGjk9kAlx4f6usE=";
   };
 in {
   mainline = libsForQt5.callPackage ./generic.nix rec {
     pname = "yuzu-mainline";
-    version = "1245";
+    version = "1390";
 
     src = fetchFromGitHub {
       owner = "yuzu-emu";
       repo = "yuzu-mainline";
       rev = "mainline-0-${version}";
-      sha256 = "sha256-lWXlY1KQC067MvCRUFhmr0c7KDrHDuwJOhIWMKw1f+A=";
+      sha256 = "sha256-XsB5jGRGRNkmuTqTqwWy8k+iEISP39sXBuHj/Oe5YS8=";
       fetchSubmodules = true;
     };
 
@@ -30,13 +30,13 @@ in {
 
   early-access = libsForQt5.callPackage ./generic.nix rec {
     pname = "yuzu-ea";
-    version = "2945";
+    version = "3493";
 
     src = fetchFromGitHub {
       owner = "pineappleEA";
       repo = "pineapple-src";
       rev = "EA-${version}";
-      sha256 = "sha256-/051EtQxhB5oKH/JxZZ2AjnxOBcRxCBIwd4Qr8lq7Ok=";
+      sha256 = "sha256-gELa/Q/A5H8UrBFEBr3btxinD9VdST0+FDFY0WlVl1U=";
       fetchSubmodules = true;
     };
 
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index 9b9881ad7294..813971f0d34f 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -11,11 +11,11 @@
 , wrapQtAppsHook
 , alsa-lib
 , boost
-, catch2
+, catch2_3
 , cmake
 , doxygen
 , ffmpeg
-, fmt_8
+, fmt_9
 , glslang
 , libjack2
 , libopus
@@ -57,9 +57,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     alsa-lib
     boost
-    catch2
+    catch2_3
     ffmpeg
-    fmt_8
+    fmt_9
     glslang
     libjack2
     libopus
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
     udev
     zlib
     zstd
+    vulkan-headers
   ];
 
   doCheck = true;
@@ -97,6 +98,7 @@ stdenv.mkDerivation rec {
     "-DYUZU_USE_BUNDLED_FFMPEG=OFF"
     "-DYUZU_USE_BUNDLED_OPUS=OFF"
     "-DYUZU_USE_EXTERNAL_SDL2=OFF"
+    "-DYUZU_USE_EXTERNAL_VULKAN_HEADERS=OFF"
 
     "-DENABLE_QT_TRANSLATION=ON"
     "-DYUZU_USE_QT_WEB_ENGINE=ON"
