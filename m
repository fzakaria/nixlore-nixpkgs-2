From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolphin-emu-primehack: cleanup
Date: Thu, 07 Jul 2022 19:14:42 +0000
Message-ID: <180567.patch.962092c6625c@nixpkgs.nixlore.dev>
In-Reply-To: <180567@nixpkgs.nixlore.dev>
References: <180567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180567/commits/962092c6625c8508db4771ee33afd5050c60e6f0
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/primehack.nix       | 39 ++++++-------------
 1 file changed, 11 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
index 93ed03097be9..26bd959fd390 100644
--- a/pkgs/applications/emulators/dolphin-emu/primehack.nix
+++ b/pkgs/applications/emulators/dolphin-emu/primehack.nix
@@ -7,32 +7,24 @@
 , qtbase
 , bluez
 , ffmpeg
-, libao
-, libGLU
-, libGL
-, pcre
-, gettext
 , libXrandr
 , libusb1
-, libpthreadstubs
 , libXext
-, libXxf86vm
-, libXinerama
-, libSM
-, libXdmcp
-, readline
 , openal
 , udev
 , libevdev
-, portaudio
 , curl
 , alsa-lib
 , miniupnpc
 , enet
+, fmt_8
+, libGL
+, libiconv
 , mbedtls
+, pugixml
 , soundtouch
 , sfml
-, fmt
+, xxHash
 , xz
 , vulkan-loader
 , libpulseaudio
@@ -66,31 +58,23 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     ffmpeg
-    libao
-    libGLU
     libGL
-    pcre
-    gettext
-    libpthreadstubs
+    libiconv
     libpulseaudio
     libXrandr
     libXext
-    libXxf86vm
-    libXinerama
-    libSM
-    readline
     openal
-    libXdmcp
-    portaudio
     libusb1
     libpng
     hidapi
     miniupnpc
     enet
+    fmt_8
     mbedtls
+    pugixml
     soundtouch
     sfml
-    fmt
+    xxHash
     xz
     qtbase
   ] ++ lib.optionals stdenv.isLinux [
@@ -107,6 +91,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DDISTRIBUTOR=NixOS"
     "-DUSE_SHARED_ENET=ON"
     "-DENABLE_LTO=ON"
   ] ++ lib.optionals stdenv.isDarwin [
@@ -121,9 +106,7 @@ stdenv.mkDerivation rec {
   ];
 
   # - Allow Dolphin to use nix-provided libraries instead of building them
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
-  '' + lib.optionalString stdenv.isDarwin ''
+  postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
     substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
   '';
