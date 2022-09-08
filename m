From: "SuperSamus" <40663462+SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolphin-emu-beta: cleanup
Date: Thu, 08 Sep 2022 18:16:16 +0000
Message-ID: <190373.patch.e8743bf62d00@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373/commits/e8743bf62d00b05c3cc8d177895d0762e9bad0aa
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/master.nix          | 46 ++++++-------------
 1 file changed, 14 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/master.nix b/pkgs/applications/emulators/dolphin-emu/master.nix
index de0a567b82a1..6ee11d42d014 100644
--- a/pkgs/applications/emulators/dolphin-emu/master.nix
+++ b/pkgs/applications/emulators/dolphin-emu/master.nix
@@ -7,24 +7,13 @@
 , qtbase
 , bluez
 , ffmpeg
-, libao
-, libGLU
 , libGL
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
@@ -38,6 +27,9 @@
 , vulkan-loader
 , libpulseaudio
 , bzip2
+, libiconv
+, pugixml
+, xxHash
 
   # Used in passthru
 , testers
@@ -83,18 +75,13 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     ffmpeg
-    libao
-    libGLU
+    pugixml
+    xxHash
     libGL
-    pcre
-    gettext
-    libpthreadstubs
     libpulseaudio
-    libSM
-    readline
     openal
-    portaudio
     libusb1
+    libiconv
     libpng
     hidapi
     miniupnpc
@@ -109,9 +96,6 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isLinux [
     libXrandr
     libXext
-    libXxf86vm
-    libXinerama
-    libXdmcp
     bluez
     udev
     libevdev
@@ -127,6 +111,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DDISTRIBUTOR=NixOS"
     "-DUSE_SHARED_ENET=ON"
     "-DENABLE_LTO=ON"
     "-DDOLPHIN_WC_REVISION=${src.rev}"
@@ -149,13 +134,11 @@ stdenv.mkDerivation rec {
     "--set QT_QPA_PLATFORM xcb"
   ];
 
-  postPatch = ''
-    sed -i -e 's,DISTRIBUTOR "None",DISTRIBUTOR "NixOS",g' CMakeLists.txt
-  '' + lib.optionalString stdenv.isDarwin ''
-    # Allow Dolphin to use nix-provided libraries instead of submodules
-    sed -i -e 's,if(NOT APPLE),if(true),g' CMakeLists.txt
-    sed -i -e 's,if(LIBUSB_FOUND AND NOT APPLE),if(LIBUSB_FOUND),g' \
-      CMakeLists.txt
+  # Use nix-provided libraries instead of submodules
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace "if(NOT APPLE)" "if(true)" \
+      --replace "if(LIBUSB_FOUND AND NOT APPLE)" "if(LIBUSB_FOUND)"
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -167,7 +150,6 @@ stdenv.mkDerivation rec {
     ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
   '';
 
-
   passthru = {
     tests.version = testers.testVersion {
       package = dolphin-emu-beta;
@@ -188,10 +170,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://dolphin-emu.org";
     description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-    branch = "master";
     mainProgram = "Dolphin";
-    platforms = platforms.unix;
+    branch = "master";
     license = licenses.gpl2Plus;
+    platforms = platforms.unix;
     maintainers = with maintainers; [
       MP2E
       ashkitten
