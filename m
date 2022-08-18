From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use lib.boolToCMakeString where possible
Date: Thu, 18 Aug 2022 21:05:57 +0000
Message-ID: <187347.patch.be76a307bcd2@nixpkgs.nixlore.dev>
In-Reply-To: <187347@nixpkgs.nixlore.dev>
References: <187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187347/commits/be76a307bcd26a9ec237fb58b23d81c07656fdce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/adlplug/default.nix   |  2 +-
 pkgs/applications/audio/cantata/default.nix   |  2 +-
 pkgs/applications/audio/furnace/default.nix   |  4 +-
 .../audio/radiotray-ng/default.nix            |  2 +-
 pkgs/applications/audio/scream/default.nix    |  6 +--
 pkgs/applications/audio/sonic-pi/default.nix  |  4 +-
 .../applications/emulators/ppsspp/default.nix |  6 +--
 .../graphics/drawpile/default.nix             | 13 +++----
 pkgs/applications/graphics/monado/default.nix |  2 +-
 .../graphics/renderdoc/default.nix            |  3 +-
 pkgs/applications/misc/blender/default.nix    |  2 +-
 .../instant-messengers/psi-plus/default.nix   |  4 +-
 .../instant-messengers/utox/default.nix       |  2 +-
 .../networking/irc/weechat/default.nix        |  2 +-
 .../networking/p2p/transmission/default.nix   | 20 ++++------
 .../networking/remote/freerdp/default.nix     |  3 +-
 .../networking/remote/remmina/default.nix     |  4 +-
 .../networking/sniffers/wireshark/default.nix |  4 +-
 .../office/beamerpresenter/default.nix        |  4 +-
 pkgs/applications/radio/gnss-sdr/default.nix  | 10 ++---
 pkgs/applications/radio/sdrpp/default.nix     |  2 +-
 pkgs/applications/radio/uhd/3.5.nix           | 37 +++++++++---------
 pkgs/applications/radio/uhd/default.nix       | 33 ++++++++--------
 .../science/logic/klee/default.nix            | 16 ++++----
 .../science/logic/monosat/default.nix         |  6 +--
 .../machine-learning/shogun/default.nix       | 12 +++---
 .../science/math/caffe/default.nix            |  8 ++--
 .../science/math/yacas/default.nix            |  6 +--
 .../science/misc/openmvg/default.nix          |  4 +-
 pkgs/data/themes/qtcurve/default.nix          |  2 +-
 pkgs/development/compilers/dictu/default.nix  |  6 +--
 .../compilers/llvm/10/llvm/default.nix        |  2 +-
 .../compilers/llvm/11/llvm/default.nix        |  2 +-
 .../compilers/llvm/12/llvm/default.nix        |  2 +-
 .../compilers/llvm/13/llvm/default.nix        |  2 +-
 .../compilers/llvm/14/llvm/default.nix        |  2 +-
 .../compilers/llvm/5/llvm/default.nix         |  2 +-
 .../compilers/llvm/6/llvm/default.nix         |  2 +-
 .../compilers/llvm/7/llvm/default.nix         |  2 +-
 .../compilers/llvm/8/llvm/default.nix         |  2 +-
 .../compilers/llvm/9/llvm/default.nix         |  2 +-
 .../compilers/llvm/git/llvm/default.nix       |  2 +-
 .../interpreters/supercollider/default.nix    |  2 +-
 .../libraries/arrow-cpp/default.nix           | 20 +++++-----
 .../libraries/audio/rtaudio/default.nix       |  8 ++--
 .../libraries/audio/rtmidi/default.nix        |  6 +--
 .../cassandra-cpp-driver/default.nix          |  7 ++--
 pkgs/development/libraries/catch2/3.nix       |  2 +-
 .../development/libraries/cpptoml/default.nix |  2 +-
 pkgs/development/libraries/draco/default.nix  |  9 ++---
 pkgs/development/libraries/drogon/default.nix |  2 +-
 pkgs/development/libraries/duckdb/default.nix |  9 ++---
 .../development/libraries/eccodes/default.nix |  6 +--
 pkgs/development/libraries/flann/default.nix  |  2 +-
 .../libraries/flatbuffers/default.nix         |  2 +-
 pkgs/development/libraries/fltk/common.nix    | 35 ++++++++---------
 pkgs/development/libraries/fmt/default.nix    |  2 +-
 pkgs/development/libraries/gflags/default.nix |  2 +-
 pkgs/development/libraries/glm/default.nix    |  2 +-
 .../libraries/intel-media-sdk/default.nix     |  2 +-
 pkgs/development/libraries/libftdi/1.x.nix    | 11 +++---
 pkgs/development/libraries/libvgm/default.nix | 39 +++++++++----------
 .../libraries/nlohmann_json/default.nix       |  2 +-
 pkgs/development/libraries/opencv/3.x.nix     | 30 +++++++-------
 pkgs/development/libraries/opencv/4.x.nix     | 28 +++++++------
 pkgs/development/libraries/opencv/default.nix | 13 +++----
 .../development/libraries/openhmd/default.nix |  6 +--
 .../libraries/openjpeg/default.nix            |  2 +-
 .../libraries/physics/geant4/default.nix      | 14 +++----
 .../libraries/physics/hepmc3/default.nix      |  2 +-
 .../development/libraries/pugixml/default.nix |  2 +-
 .../libraries/science/math/faiss/default.nix  |  4 +-
 pkgs/development/libraries/spdlog/default.nix |  4 +-
 .../libraries/webkitgtk/default.nix           |  8 ++--
 .../python-modules/h5py/default.nix           |  2 +-
 .../python-modules/hoomd-blue/default.nix     | 19 ++++-----
 .../tools/build-managers/cmake/default.nix    |  4 +-
 pkgs/development/tools/castxml/default.nix    |  4 +-
 .../poetry2nix/overrides/default.nix          |  2 +-
 pkgs/games/minetest/default.nix               |  6 +--
 pkgs/games/super-tux-kart/default.nix         |  2 +-
 pkgs/os-specific/linux/read-edid/default.nix  |  3 +-
 pkgs/os-specific/linux/tiscamera/default.nix  |  8 ++--
 pkgs/servers/gerbera/default.nix              |  2 +-
 pkgs/servers/monitoring/icinga2/default.nix   |  2 +-
 pkgs/servers/nosql/arangodb/default.nix       |  4 +-
 pkgs/servers/uhub/default.nix                 |  2 +-
 pkgs/tools/compression/zfp/default.nix        |  2 +-
 pkgs/tools/compression/zstd/default.nix       |  2 +-
 pkgs/tools/filesystems/ceph/default.nix       |  2 +-
 pkgs/tools/inputmethods/fcitx/unwrapped.nix   |  2 +-
 pkgs/tools/networking/p2p/amule/default.nix   |  8 ++--
 pkgs/tools/package-management/apt/default.nix |  4 +-
 pkgs/tools/wayland/wl-mirror/default.nix      |  2 +-
 94 files changed, 286 insertions(+), 334 deletions(-)

diff --git a/pkgs/applications/audio/adlplug/default.nix b/pkgs/applications/audio/adlplug/default.nix
index a0f5b48a6323..9284c7743b94 100644
--- a/pkgs/applications/audio/adlplug/default.nix
+++ b/pkgs/applications/audio/adlplug/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DADLplug_CHIP=${chip}"
     "-DADLplug_USE_SYSTEM_FMT=ON"
-    "-DADLplug_Jack=${if withJack then "ON" else "OFF"}"
+    "-DADLplug_Jack=${lib.boolToCMakeString withJack}"
   ];
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index c5f3cfe5b68f..e2b2321ff65b 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -52,7 +52,7 @@ assert withLibVlc -> withHttpStream;
 
 let
   fstat = x: fn:
-    "-DENABLE_${fn}=${if x then "ON" else "OFF"}";
+    "-DENABLE_${fn}=${lib.boolToCMakeString x}";
 
   withUdisks = (withTaglib && withDevices);
 
diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
index cbd15248fee6..15f81f9da79d 100644
--- a/pkgs/applications/audio/furnace/default.nix
+++ b/pkgs/applications/audio/furnace/default.nix
@@ -52,14 +52,14 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DBUILD_GUI=${if withGUI then "ON" else "OFF"}"
+    "-DBUILD_GUI=${lib.boolToCMakeString withGUI}"
     "-DSYSTEM_FFTW=ON"
     "-DSYSTEM_FMT=ON"
     "-DSYSTEM_LIBSNDFILE=ON"
     "-DSYSTEM_RTMIDI=ON"
     "-DSYSTEM_SDL2=ON"
     "-DSYSTEM_ZLIB=ON"
-    "-DWITH_JACK=${if withJACK then "ON" else "OFF"}"
+    "-DWITH_JACK=${lib.boolToCMakeString withJACK}"
     "-DWARNINGS_ARE_ERRORS=ON"
   ];
 
diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
index dd3ba17e6334..f5a83fc1331b 100644
--- a/pkgs/applications/audio/radiotray-ng/default.nix
+++ b/pkgs/applications/audio/radiotray-ng/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DBUILD_TESTS=${lib.boolToCMakeString doCheck}"
   ];
 
   checkInputs = [ gtest ];
diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
index f2526903f368..3d9ce1c49d62 100644
--- a/pkgs/applications/audio/scream/default.nix
+++ b/pkgs/applications/audio/scream/default.nix
@@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   cmakeFlags = [
-    "-DPULSEAUDIO_ENABLE=${if pulseSupport then "ON" else "OFF"}"
-    "-DALSA_ENABLE=${if alsaSupport then "ON" else "OFF"}"
-    "-DJACK_ENABLE=${if jackSupport then "ON" else "OFF"}"
+    "-DPULSEAUDIO_ENABLE=${lib.boolToCMakeString pulseSupport}"
+    "-DALSA_ENABLE=${lib.boolToCMakeString alsaSupport}"
+    "-DJACK_ENABLE=${lib.boolToCMakeString jackSupport}"
   ];
 
   cmakeDir = "../Receivers/unix";
diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index 051a326c607d..7a9f458fad56 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -103,8 +103,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DUSE_SYSTEM_LIBS=ON"
-    "-DBUILD_IMGUI_INTERFACE=${if withImGui then "ON" else "OFF"}"
-    "-DWITH_QT_GUI_WEBENGINE=${if withTauWidget then "ON" else "OFF"}"
+    "-DBUILD_IMGUI_INTERFACE=${lib.boolToCMakeString withImGui}"
+    "-DWITH_QT_GUI_WEBENGINE=${lib.boolToCMakeString withTauWidget}"
   ];
 
   doCheck = true;
diff --git a/pkgs/applications/emulators/ppsspp/default.nix b/pkgs/applications/emulators/ppsspp/default.nix
index 6281cbd2c088..d8a7eff2d3af 100644
--- a/pkgs/applications/emulators/ppsspp/default.nix
+++ b/pkgs/applications/emulators/ppsspp/default.nix
@@ -75,13 +75,13 @@ in
       ++ lib.optionals vulkanWayland [ wayland libffi ];
 
     cmakeFlags = [
-      "-DHEADLESS=${if enableQt then "OFF" else "ON"}"
+      "-DHEADLESS=${lib.boolToCMakeString enableQt}"
       "-DOpenGL_GL_PREFERENCE=GLVND"
       "-DUSE_SYSTEM_FFMPEG=ON"
       "-DUSE_SYSTEM_LIBZIP=ON"
       "-DUSE_SYSTEM_SNAPPY=ON"
-      "-DUSE_WAYLAND_WSI=${if vulkanWayland then "ON" else "OFF"}"
-      "-DUSING_QT_UI=${if enableQt then "ON" else "OFF"}"
+      "-DUSE_WAYLAND_WSI=${lib.boolToCMakeString vulkanWayland}"
+      "-DUSING_QT_UI=${lib.boolToCMakeString enableQt}"
     ];
 
     desktopItems = [(makeDesktopItem {
diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index 09d51db254ba..5cd333f04895 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -63,9 +63,6 @@ let
     qtx11extras
   ];
 
-  boolToFlag = bool:
-    if bool then "ON" else "OFF";
-
 in mkDerivation rec {
   pname = "drawpile";
   version = "2.1.20";
@@ -89,11 +86,11 @@ in mkDerivation rec {
   cmakeFlags = [
     "-Wno-dev"
     "-DINITSYS=systemd"
-    "-DCLIENT=${boolToFlag buildClient}"
-    "-DSERVER=${boolToFlag buildServer}"
-    "-DSERVERGUI=${boolToFlag buildServerGui}"
-    "-DTOOLS=${boolToFlag buildExtraTools}"
-    "-DKIS_TABLET=${boolToFlag enableKisTablet}"
+    "-DCLIENT=${lib.boolToCMakeString buildClient}"
+    "-DSERVER=${lib.boolToCMakeString buildServer}"
+    "-DSERVERGUI=${lib.boolToCMakeString buildServerGui}"
+    "-DTOOLS=${lib.boolToCMakeString buildExtraTools}"
+    "-DKIS_TABLET=${lib.boolToCMakeString enableKisTablet}"
   ];
 
   meta = {
diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 99e7b042d161..01b596eb705e 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DXRT_FEATURE_SERVICE=${if serviceSupport then "ON" else "OFF"}"
+    "-DXRT_FEATURE_SERVICE=${lib.boolToCMakeString serviceSupport}"
     "-DXRT_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH=ON"
   ];
 
diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
index aa452f8de2c7..d9b0dcc0d279 100644
--- a/pkgs/applications/graphics/renderdoc/default.nix
+++ b/pkgs/applications/graphics/renderdoc/default.nix
@@ -28,7 +28,6 @@ let
     rev = "renderdoc-modified-7";
     sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
   };
-  cmakeBool = b: if b then "ON" else "OFF";
 in
 mkDerivation rec {
   pname = "renderdoc";
@@ -61,7 +60,7 @@ mkDerivation rec {
     "-DBUILD_VERSION_DIST_VER=${version}"
     "-DBUILD_VERSION_DIST_CONTACT=https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/renderdoc"
     "-DBUILD_VERSION_STABLE=ON"
-    "-DENABLE_WAYLAND=${cmakeBool waylandSupport}"
+    "-DENABLE_WAYLAND=${lib.boolToCMakeString waylandSupport}"
   ];
 
   # TODO: define these in the above array via placeholders, once those are widely supported
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 83e25a37e5d3..d80ebb8183d9 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
       "-DWITH_OPENVDB=ON"
       "-DWITH_TBB=ON"
       "-DWITH_IMAGE_OPENJPEG=ON"
-      "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
+      "-DWITH_OPENCOLLADA=${lib.boolToCMakeString colladaSupport}"
     ]
     ++ optionals stdenv.isDarwin [
       "-DWITH_CYCLES_OSL=OFF" # requires LLVM
diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index c5e5b063c4e2..77c452abdffe 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -54,8 +54,8 @@ mkDerivation rec {
 
   cmakeFlags = [
     "-DCHAT_TYPE=${chatType}"
-    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
-    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
+    "-DENABLE_PLUGINS=${lib.boolToCMakeString enablePlugins}"
+    "-DBUILD_PSIMEDIA=${lib.boolToCMakeString enablePsiMedia}"
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/instant-messengers/utox/default.nix b/pkgs/applications/networking/instant-messengers/utox/default.nix
index 4392f5879954..75636dc5f04e 100644
--- a/pkgs/applications/networking/instant-messengers/utox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/utox/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DENABLE_AUTOUPDATE=OFF"
-    "-DENABLE_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DENABLE_TESTS=${lib.boolToCMakeString doCheck}"
   ];
 
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 4631cef04fa1..9df0aa8f504b 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -47,7 +47,7 @@ let
         "-DENABLE_PHP=OFF"
       ]
         ++ optionals stdenv.isDarwin ["-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib"]
-        ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins
+        ++ map (p: "-D${p.cmakeFlag}=" + (lib.boolToCMakeString p.enabled)) plugins
         ;
 
       nativeBuildInputs = [ cmake pkg-config makeWrapper asciidoctor ];
diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index f5a8188334ce..2028c4ae5a53 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -47,18 +47,14 @@ in stdenv.mkDerivation {
 
   outputs = [ "out" "apparmor" ];
 
-  cmakeFlags =
-    let
-      mkFlag = opt: if opt then "ON" else "OFF";
-    in
-    [
-      "-DENABLE_MAC=OFF" # requires xcodebuild
-      "-DENABLE_GTK=${mkFlag enableGTK3}"
-      "-DENABLE_QT=${mkFlag enableQt}"
-      "-DENABLE_DAEMON=${mkFlag enableDaemon}"
-      "-DENABLE_CLI=${mkFlag enableCli}"
-      "-DINSTALL_LIB=${mkFlag installLib}"
-    ];
+  cmakeFlags = [
+    "-DENABLE_MAC=OFF" # requires xcodebuild
+    "-DENABLE_GTK=${lib.boolToCMakeString enableGTK3}"
+    "-DENABLE_QT=${lib.boolToCMakeString enableQt}"
+    "-DENABLE_DAEMON=${lib.boolToCMakeString enableDaemon}"
+    "-DENABLE_CLI=${lib.boolToCMakeString enableCli}"
+    "-DINSTALL_LIB=${lib.boolToCMakeString installLib}"
+  ];
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index c769b7de6c86..5e397c50a909 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -40,7 +40,6 @@
 }:
 
 let
-  cmFlag = flag: if flag then "ON" else "OFF";
   disabledTests = [
     # this one is probably due to our sandbox
     {
@@ -120,7 +119,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ]
-    ++ lib.mapAttrsToList (k: v: "-D${k}=${if v then "ON" else "OFF"}") {
+    ++ lib.mapAttrsToList (k: v: "-D${k}=${lib.boolToCMakeString v}") {
     BUILD_TESTING = doCheck;
     WITH_CUNIT = doCheck;
     WITH_CUPS = (cups != null);
diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 20496f38e868..4e208be1325c 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -38,10 +38,10 @@ stdenv.mkDerivation rec {
     ++ optionals withVte [ vte ];
 
   cmakeFlags = [
-    "-DWITH_VTE=${if withVte then "ON" else "OFF"}"
+    "-DWITH_VTE=${lib.boolToCMakeString withVte}"
     "-DWITH_TELEPATHY=OFF"
     "-DWITH_AVAHI=OFF"
-    "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"
+    "-DWITH_LIBSECRET=${lib.boolToCMakeString withLibsecret}"
     "-DFREERDP_LIBRARY=${freerdp}/lib/libfreerdp2.so"
     "-DFREERDP_CLIENT_LIBRARY=${freerdp}/lib/libfreerdp-client2.so"
     "-DFREERDP_WINPR_LIBRARY=${freerdp}/lib/libwinpr2.so"
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 2f41d0ec55ff..e9ec66993e27 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -25,8 +25,8 @@ in stdenv.mkDerivation {
   };
 
   cmakeFlags = [
-    "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
-    "-DENABLE_APPLICATION_BUNDLE=${if withQt && stdenv.isDarwin then "ON" else "OFF"}"
+    "-DBUILD_wireshark=${lib.boolToCMakeString withQt}"
+    "-DENABLE_APPLICATION_BUNDLE=${lib.boolToCMakeString (withQt && stdenv.isDarwin)}"
     # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DLEMON_C_COMPILER=cc"
diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index c716323d4fcc..e562f3552243 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -65,8 +65,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DGIT_VERSION=OFF"
-    "-DUSE_POPPLER=${if usePoppler then "ON" else "OFF"}"
-    "-DUSE_MUPDF=${if useMupdf then "ON" else "OFF"}"
+    "-DUSE_POPPLER=${lib.boolToCMakeString usePoppler}"
+    "-DUSE_MUPDF=${lib.boolToCMakeString useMupdf}"
     "-DUSE_MUJS=OFF"
     "-DUSE_GUMBO=ON"
     "-DUSE_TRANSLATIONS=ON"
diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
index 6aac0112f961..6f387a4bd192 100644
--- a/pkgs/applications/radio/gnss-sdr/default.nix
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -88,11 +88,11 @@ gnuradio.pkgs.mkDerivation rec {
     "-DENABLE_OWN_ARMADILLO=OFF"
     "-DENABLE_ORC=ON"
     "-DENABLE_LOG=ON"
-    "-DENABLE_RAW_UDP=${if enableRawUdp then "ON" else "OFF"}"
-    "-DENABLE_UHD=${if (gnuradio.hasFeature "gr-uhd") then "ON" else "OFF"}"
-    "-DENABLE_FMCOMMS2=${if (gnuradio.hasFeature "gr-iio" && gnuradio.hasFeature "gr-pdu") then "ON" else "OFF"}"
-    "-DENABLE_PLUTOSDR=${if (gnuradio.hasFeature "gr-iio") then "ON" else "OFF"}"
-    "-DENABLE_AD9361=${if (gnuradio.hasFeature "gr-pdu") then "ON" else "OFF"}"
+    "-DENABLE_RAW_UDP=${lib.boolToCMakeString enableRawUdp}"
+    "-DENABLE_UHD=${lib.boolToCMakeString (gnuradio.hasFeature "gr-uhd")}"
+    "-DENABLE_FMCOMMS2=${lib.boolToCMakeString (gnuradio.hasFeature "gr-iio" && gnuradio.hasFeature "gr-pdu")}"
+    "-DENABLE_PLUTOSDR=${lib.boolToCMakeString (gnuradio.hasFeature "gr-iio")}"
+    "-DENABLE_AD9361=${lib.boolToCMakeString (gnuradio.hasFeature "gr-pdu")}"
     "-DENABLE_UNIT_TESTING=OFF"
 
     # gnss-sdr doesn't truly depend on BLAS or LAPACK, as long as
diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
index f2bb7920ea43..49368e40b2bb 100644
--- a/pkgs/applications/radio/sdrpp/default.nix
+++ b/pkgs/applications/radio/sdrpp/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional portaudio_sink portaudio
     ++ lib.optional m17_decoder codec2;
 
-  cmakeFlags = lib.mapAttrsToList (k: v: "-D${k}=${if v then "ON" else "OFF"}") {
+  cmakeFlags = lib.mapAttrsToList (k: v: "-D${k}=${lib.boolToCMakeString v}") {
     OPT_BUILD_AIRSPY_SOURCE = airspy_source;
     OPT_BUILD_AIRSPYHF_SOURCE = airspyhf_source;
     OPT_BUILD_BLADERF_SOURCE = bladerf_source;
diff --git a/pkgs/applications/radio/uhd/3.5.nix b/pkgs/applications/radio/uhd/3.5.nix
index c0cb7b62aac4..f6c62752aed1 100644
--- a/pkgs/applications/radio/uhd/3.5.nix
+++ b/pkgs/applications/radio/uhd/3.5.nix
@@ -33,7 +33,6 @@
 }:
 
 let
-  onOffBool = b: if b then "ON" else "OFF";
   inherit (lib) optionals;
 in
 
@@ -59,25 +58,25 @@ stdenv.mkDerivation rec {
     "-DENABLE_LIBUHD=ON"
     "-DENABLE_USB=ON"
     "-DENABLE_TESTS=ON" # This installs tests as well so we delete them via postPhases
-    "-DENABLE_EXAMPLES=${onOffBool enableExamples}"
-    "-DENABLE_UTILS=${onOffBool enableUtils}"
-    "-DENABLE_LIBUHD_C_API=${onOffBool enableLibuhd_C_api}"
-    "-DENABLE_LIBUHD_PYTHON_API=${onOffBool enableLibuhd_Python_api}"
-    "-DENABLE_LIBERIO=${onOffBool enableLiberio}"
-    "-DENABLE_DPDK=${onOffBool enableDpdk}"
+    "-DENABLE_EXAMPLES=${lib.boolToCMakeString enableExamples}"
+    "-DENABLE_UTILS=${lib.boolToCMakeString enableUtils}"
+    "-DENABLE_LIBUHD_C_API=${lib.boolToCMakeString enableLibuhd_C_api}"
+    "-DENABLE_LIBUHD_PYTHON_API=${lib.boolToCMakeString enableLibuhd_Python_api}"
+    "-DENABLE_LIBERIO=${lib.boolToCMakeString enableLiberio}"
+    "-DENABLE_DPDK=${lib.boolToCMakeString enableDpdk}"
     # Devices
-    "-DENABLE_OCTOCLOCK=${onOffBool enableOctoClock}"
-    "-DENABLE_MPMD=${onOffBool enableMpmd}"
-    "-DENABLE_B100=${onOffBool enableB100}"
-    "-DENABLE_B200=${onOffBool enableB200}"
-    "-DENABLE_USRP1=${onOffBool enableUsrp1}"
-    "-DENABLE_USRP2=${onOffBool enableUsrp2}"
-    "-DENABLE_X300=${onOffBool enableX300}"
-    "-DENABLE_N230=${onOffBool enableN230}"
-    "-DENABLE_N300=${onOffBool enableN300}"
-    "-DENABLE_N320=${onOffBool enableN320}"
-    "-DENABLE_E300=${onOffBool enableE300}"
-    "-DENABLE_E320=${onOffBool enableE320}"
+    "-DENABLE_OCTOCLOCK=${lib.boolToCMakeString enableOctoClock}"
+    "-DENABLE_MPMD=${lib.boolToCMakeString enableMpmd}"
+    "-DENABLE_B100=${lib.boolToCMakeString enableB100}"
+    "-DENABLE_B200=${lib.boolToCMakeString enableB200}"
+    "-DENABLE_USRP1=${lib.boolToCMakeString enableUsrp1}"
+    "-DENABLE_USRP2=${lib.boolToCMakeString enableUsrp2}"
+    "-DENABLE_X300=${lib.boolToCMakeString enableX300}"
+    "-DENABLE_N230=${lib.boolToCMakeString enableN230}"
+    "-DENABLE_N300=${lib.boolToCMakeString enableN300}"
+    "-DENABLE_N320=${lib.boolToCMakeString enableN320}"
+    "-DENABLE_E300=${lib.boolToCMakeString enableE300}"
+    "-DENABLE_E320=${lib.boolToCMakeString enableE320}"
   ]
     # TODO: Check if this still needed
     # ABI differences GCC 7.1
diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index 6fa8462ec10c..841439dfa127 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -31,7 +31,6 @@
 }:
 
 let
-  onOffBool = b: if b then "ON" else "OFF";
   inherit (lib) optionals;
 in
 
@@ -59,23 +58,23 @@ stdenv.mkDerivation rec {
     "-DENABLE_LIBUHD=ON"
     "-DENABLE_USB=ON"
     "-DENABLE_TESTS=ON" # This installs tests as well so we delete them via postPhases
-    "-DENABLE_EXAMPLES=${onOffBool enableExamples}"
-    "-DENABLE_UTILS=${onOffBool enableUtils}"
-    "-DENABLE_C_API=${onOffBool enableCApi}"
-    "-DENABLE_PYTHON_API=${onOffBool enablePythonApi}"
-    "-DENABLE_DPDK=${onOffBool enableDpdk}"
+    "-DENABLE_EXAMPLES=${lib.boolToCMakeString enableExamples}"
+    "-DENABLE_UTILS=${lib.boolToCMakeString enableUtils}"
+    "-DENABLE_C_API=${lib.boolToCMakeString enableCApi}"
+    "-DENABLE_PYTHON_API=${lib.boolToCMakeString enablePythonApi}"
+    "-DENABLE_DPDK=${lib.boolToCMakeString enableDpdk}"
     # Devices
-    "-DENABLE_OCTOCLOCK=${onOffBool enableOctoClock}"
-    "-DENABLE_MPMD=${onOffBool enableMpmd}"
-    "-DENABLE_B100=${onOffBool enableB100}"
-    "-DENABLE_B200=${onOffBool enableB200}"
-    "-DENABLE_USRP1=${onOffBool enableUsrp1}"
-    "-DENABLE_USRP2=${onOffBool enableUsrp2}"
-    "-DENABLE_X300=${onOffBool enableX300}"
-    "-DENABLE_N300=${onOffBool enableN300}"
-    "-DENABLE_N320=${onOffBool enableN320}"
-    "-DENABLE_E300=${onOffBool enableE300}"
-    "-DENABLE_E320=${onOffBool enableE320}"
+    "-DENABLE_OCTOCLOCK=${lib.boolToCMakeString enableOctoClock}"
+    "-DENABLE_MPMD=${lib.boolToCMakeString enableMpmd}"
+    "-DENABLE_B100=${lib.boolToCMakeString enableB100}"
+    "-DENABLE_B200=${lib.boolToCMakeString enableB200}"
+    "-DENABLE_USRP1=${lib.boolToCMakeString enableUsrp1}"
+    "-DENABLE_USRP2=${lib.boolToCMakeString enableUsrp2}"
+    "-DENABLE_X300=${lib.boolToCMakeString enableX300}"
+    "-DENABLE_N300=${lib.boolToCMakeString enableN300}"
+    "-DENABLE_N320=${lib.boolToCMakeString enableN320}"
+    "-DENABLE_E300=${lib.boolToCMakeString enableE300}"
+    "-DENABLE_E320=${lib.boolToCMakeString enableE320}"
   ]
     # TODO: Check if this still needed
     # ABI differences GCC 7.1
diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index ae4b7ee36636..34874c0a23f4 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -81,18 +81,16 @@ clang.stdenv.mkDerivation rec {
     (lit.override { python3 = kleePython; })
   ];
 
-  cmakeFlags = let
-    onOff = val: if val then "ON" else "OFF";
-  in [
+  cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=${if debug then "Debug" else if !debug && includeDebugInfo then "RelWithDebInfo" else "MinSizeRel"}"
     "-DKLEE_RUNTIME_BUILD_TYPE=${if debugRuntime then "Debug" else "Release"}"
-    "-DKLEE_ENABLE_TIMESTAMP=${onOff false}"
-    "-DENABLE_KLEE_UCLIBC=${onOff true}"
+    "-DKLEE_ENABLE_TIMESTAMP=OFF"
+    "-DENABLE_KLEE_UCLIBC=ON"
     "-DKLEE_UCLIBC_PATH=${kleeuClibc}"
-    "-DENABLE_KLEE_ASSERTS=${onOff asserts}"
-    "-DENABLE_POSIX_RUNTIME=${onOff true}"
-    "-DENABLE_UNIT_TESTS=${onOff true}"
-    "-DENABLE_SYSTEM_TESTS=${onOff true}"
+    "-DENABLE_KLEE_ASSERTS=${lib.boolToCMakeString asserts}"
+    "-DENABLE_POSIX_RUNTIME=ON"
+    "-DENABLE_UNIT_TESTS=ON"
+    "-DENABLE_SYSTEM_TESTS=ON"
     "-DGTEST_SRC_DIR=${gtest.src}"
     "-DGTEST_INCLUDE_DIR=${gtest.src}/googletest/include"
     "-Wno-dev"
diff --git a/pkgs/applications/science/logic/monosat/default.nix b/pkgs/applications/science/logic/monosat/default.nix
index 2709b16c5770..73e68062c79a 100644
--- a/pkgs/applications/science/logic/monosat/default.nix
+++ b/pkgs/applications/science/logic/monosat/default.nix
@@ -6,8 +6,6 @@
 with lib;
 
 let
-  boolToCmake = x: if x then "ON" else "OFF";
-
   rev    = "1.8.0";
   sha256 = "0q3a8x3iih25xkp2bm842sm2hxlb8hxlls4qmvj7vzwrh4lvsl7b";
 
@@ -45,8 +43,8 @@ let
 
     cmakeFlags = [
       "-DBUILD_STATIC=OFF"
-      "-DJAVA=${boolToCmake includeJava}"
-      "-DGPL=${boolToCmake includeGplCode}"
+      "-DJAVA=${lib.boolToCMakeString includeJava}"
+      "-DGPL=${lib.boolToCMakeString includeGplCode}"
 
       # file RPATH_CHANGE could not write new RPATH
       "-DCMAKE_SKIP_BUILD_RPATH=ON"
diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
index c7209d00af51..083a7ac090de 100644
--- a/pkgs/applications/science/machine-learning/shogun/default.nix
+++ b/pkgs/applications/science/machine-learning/shogun/default.nix
@@ -124,9 +124,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals pythonSupport (with python3Packages; [ python numpy ])
     ++ lib.optional opencvSupport opencv;
 
-  cmakeFlags = let
-    enableIf = cond: if cond then "ON" else "OFF";
-  in [
+  cmakeFlags = [
     "-DBUILD_META_EXAMPLES=ON"
     "-DCMAKE_DISABLE_FIND_PACKAGE_ARPACK=ON"
     "-DCMAKE_DISABLE_FIND_PACKAGE_ARPREC=ON"
@@ -135,12 +133,12 @@ stdenv.mkDerivation rec {
     "-DCMAKE_DISABLE_FIND_PACKAGE_TFLogger=ON"
     "-DCMAKE_DISABLE_FIND_PACKAGE_ViennaCL=ON"
     "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;TrainedModelSerialization'"  # Sporadic segfault
-    "-DENABLE_TESTING=${enableIf doCheck}"
+    "-DENABLE_TESTING=${lib.boolToCMakeString doCheck}"
     "-DDISABLE_META_INTEGRATION_TESTS=ON"
     "-DTRAVIS_DISABLE_META_CPP=ON"
-    "-DINTERFACE_PYTHON=${enableIf pythonSupport}"
-    "-DOpenCV=${enableIf opencvSupport}"
-    "-DUSE_SVMLIGHT=${enableIf withSvmLight}"
+    "-DINTERFACE_PYTHON=${lib.boolToCMakeString pythonSupport}"
+    "-DOpenCV=${lib.boolToCMakeString opencvSupport}"
+    "-DUSE_SVMLIGHT=${lib.boolToCMakeString withSvmLight}"
   ];
 
   CXXFLAGS = "-faligned-new";
diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
index d6c95633dd52..13c09e5ac193 100644
--- a/pkgs/applications/science/math/caffe/default.nix
+++ b/pkgs/applications/science/math/caffe/default.nix
@@ -30,8 +30,6 @@ assert ncclSupport -> cudaSupport;
 assert pythonSupport -> (python != null && numpy != null);
 
 let
-  toggle = bool: if bool then "ON" else "OFF";
-
   test_model_weights = fetchurl {
     url = "http://dl.caffe.berkeleyvision.org/bvlc_reference_caffenet.caffemodel";
     sha256 = "472d4a06035497b180636d8a82667129960371375bd10fcb6df5c6c7631f25e0";
@@ -61,9 +59,9 @@ stdenv.mkDerivation rec {
            "-DCUDA_ARCH_NAME=All"
            "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
          ] else [ "-DCPU_ONLY=ON" ])
-      ++ ["-DUSE_NCCL=${toggle ncclSupport}"]
-      ++ ["-DUSE_LEVELDB=${toggle leveldbSupport}"]
-      ++ ["-DUSE_LMDB=${toggle lmdbSupport}"];
+      ++ ["-DUSE_NCCL=${lib.boolToCMakeString ncclSupport}"]
+      ++ ["-DUSE_LEVELDB=${lib.boolToCMakeString leveldbSupport}"]
+      ++ ["-DUSE_LMDB=${lib.boolToCMakeString lmdbSupport}"];
 
   buildInputs = [ boost gflags glog protobuf hdf5-cpp opencv3 blas ]
                 ++ lib.optional cudaSupport cudatoolkit
diff --git a/pkgs/applications/science/math/yacas/default.nix b/pkgs/applications/science/math/yacas/default.nix
index f7dc2a344e18..41cb3cffa414 100644
--- a/pkgs/applications/science/math/yacas/default.nix
+++ b/pkgs/applications/science/math/yacas/default.nix
@@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   cmakeFlags = [
-    "-DENABLE_CYACAS_GUI=${if enableGui then "ON" else "OFF"}"
-    "-DENABLE_CYACAS_KERNEL=${if enableJupyter then "ON" else "OFF"}"
-    "-DENABLE_JYACAS=${if enableJava then "ON" else "OFF"}"
+    "-DENABLE_CYACAS_GUI=${lib.boolToCMakeString enableGui}"
+    "-DENABLE_CYACAS_KERNEL=${lib.boolToCMakeString enableJupyter}"
+    "-DENABLE_JYACAS=${lib.boolToCMakeString enableJava}"
     "-DENABLE_CYACAS_UNIT_TESTS=ON"
   ];
   patches = [
diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
index 81c377a91c78..6a6bab32f909 100644
--- a/pkgs/applications/science/misc/openmvg/default.nix
+++ b/pkgs/applications/science/misc/openmvg/default.nix
@@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DCMAKE_CXX_FLAGS=-std=c++11"
-    "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
-    "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
+    "-DOpenMVG_BUILD_EXAMPLES=${lib.boolToCMakeString enableExamples}"
+    "-DOpenMVG_BUILD_DOC=${lib.boolToCMakeString enableDocs}"
   ];
 
   cmakeDir = "./src";
diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index 0b639133a4a7..3dd9c144fbd6 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -55,7 +55,7 @@ mkDerivation rec {
   '';
 
   configureFlags = [
-    "-DENABLE_GTK2=${if gtk2Support then "ON" else "OFF"}"
+    "-DENABLE_GTK2=${lib.boolToCMakeString gtk2Support}"
     "-DENABLE_QT4=OFF"
   ];
 
diff --git a/pkgs/development/compilers/dictu/default.nix b/pkgs/development/compilers/dictu/default.nix
index 113f9291df2c..03a1542906e1 100644
--- a/pkgs/development/compilers/dictu/default.nix
+++ b/pkgs/development/compilers/dictu/default.nix
@@ -39,9 +39,9 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DBUILD_CLI=${if cliSupport then "ON" else "OFF"}"
-    "-DDISABLE_HTTP=${if httpSupport then "OFF" else "ON"}"
-    "-DDISABLE_LINENOISE=${if linenoiseSupport then "OFF" else "ON"}"
+    "-DBUILD_CLI=${lib.boolToCMakeString cliSupport}"
+    "-DDISABLE_HTTP=${lib.boolToCMakeString httpSupport}"
+    "-DDISABLE_LINENOISE=${lib.boolToCMakeString linenoiseSupport}"
   ] ++ lib.optionals enableLTO [ # TODO: LTO with LLVM
     "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
     "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
index bb1b90b36a92..535890f1af49 100644
--- a/pkgs/development/compilers/llvm/10/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/10/llvm/default.nix
@@ -174,7 +174,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/11/llvm/default.nix b/pkgs/development/compilers/llvm/11/llvm/default.nix
index a038795a4df1..d377c7fc8880 100644
--- a/pkgs/development/compilers/llvm/11/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/11/llvm/default.nix
@@ -176,7 +176,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index 435744b073f7..570a1e6966e4 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -166,7 +166,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/13/llvm/default.nix b/pkgs/development/compilers/llvm/13/llvm/default.nix
index 6372655b7ed4..ec24d7c86a1e 100644
--- a/pkgs/development/compilers/llvm/13/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/13/llvm/default.nix
@@ -128,7 +128,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/14/llvm/default.nix b/pkgs/development/compilers/llvm/14/llvm/default.nix
index 395f2b22b964..a4fd8d98ecde 100644
--- a/pkgs/development/compilers/llvm/14/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/14/llvm/default.nix
@@ -139,7 +139,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/5/llvm/default.nix b/pkgs/development/compilers/llvm/5/llvm/default.nix
index cf668cd566a6..b58bc44f87ed 100644
--- a/pkgs/development/compilers/llvm/5/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/5/llvm/default.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
 
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/6/llvm/default.nix b/pkgs/development/compilers/llvm/6/llvm/default.nix
index 61f9234274d3..fd74b7116fc7 100644
--- a/pkgs/development/compilers/llvm/6/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/6/llvm/default.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/7/llvm/default.nix b/pkgs/development/compilers/llvm/7/llvm/default.nix
index b324e1a0e4d6..82e25b821c1a 100644
--- a/pkgs/development/compilers/llvm/7/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/7/llvm/default.nix
@@ -162,7 +162,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/8/llvm/default.nix b/pkgs/development/compilers/llvm/8/llvm/default.nix
index efd1707eb337..b13ff220a511 100644
--- a/pkgs/development/compilers/llvm/8/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/8/llvm/default.nix
@@ -156,7 +156,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/9/llvm/default.nix b/pkgs/development/compilers/llvm/9/llvm/default.nix
index 1dd1455ed6d6..a601a5f10f5f 100644
--- a/pkgs/development/compilers/llvm/9/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/9/llvm/default.nix
@@ -171,7 +171,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
index d2059cc66ba2..48f9c023fdea 100644
--- a/pkgs/development/compilers/llvm/git/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/git/llvm/default.nix
@@ -122,7 +122,7 @@ in stdenv.mkDerivation (rec {
   in flagsForLlvmConfig ++ [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
-    "-DLLVM_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DLLVM_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index ecb3d5787eb3..d0f5a667fcdd 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -36,7 +36,7 @@ mkDerivation rec {
 
   cmakeFlags = [
     "-DSC_WII=OFF"
-    "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
+    "-DSC_EL=${lib.boolToCMakeString useSCEL}"
   ];
 
   passthru.tests = {
diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index d3b736fbe0f0..2f84270f62cc 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -161,8 +161,8 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DARROW_BUILD_SHARED=${if enableShared then "ON" else "OFF"}"
-    "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
+    "-DARROW_BUILD_SHARED=${lib.boolToCMakeString enableShared}"
+    "-DARROW_BUILD_STATIC=${lib.boolToCMakeString (!enableShared)}"
     "-DARROW_BUILD_TESTS=ON"
     "-DARROW_BUILD_INTEGRATION=ON"
     "-DARROW_BUILD_UTILITIES=ON"
@@ -170,20 +170,20 @@ stdenv.mkDerivation rec {
     "-DARROW_VERBOSE_THIRDPARTY_BUILD=ON"
     "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
     "-Dxsimd_SOURCE=AUTO"
-    "-DARROW_DEPENDENCY_USE_SHARED=${if enableShared then "ON" else "OFF"}"
+    "-DARROW_DEPENDENCY_USE_SHARED=${lib.boolToCMakeString enableShared}"
     "-DARROW_COMPUTE=ON"
     "-DARROW_CSV=ON"
     "-DARROW_DATASET=ON"
     "-DARROW_ENGINE=ON"
     "-DARROW_FILESYSTEM=ON"
-    "-DARROW_FLIGHT_SQL=${if enableFlight then "ON" else "OFF"}"
+    "-DARROW_FLIGHT_SQL=${lib.boolToCMakeString enableFlight}"
     "-DARROW_HDFS=ON"
     "-DARROW_IPC=ON"
-    "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
+    "-DARROW_JEMALLOC=${lib.boolToCMakeString enableJemalloc}"
     "-DARROW_JSON=ON"
     "-DARROW_PLASMA=ON"
     # Disable Python for static mode because openblas is currently broken there.
-    "-DARROW_PYTHON=${if enableShared then "ON" else "OFF"}"
+    "-DARROW_PYTHON=${lib.boolToCMakeString enableShared}"
     "-DARROW_USE_GLOG=ON"
     "-DARROW_WITH_BACKTRACE=ON"
     "-DARROW_WITH_BROTLI=ON"
@@ -198,10 +198,10 @@ stdenv.mkDerivation rec {
     "-DARROW_PARQUET=ON"
     "-DARROW_SUBSTRAIT=ON"
     "-DPARQUET_BUILD_EXECUTABLES=ON"
-    "-DARROW_FLIGHT=${if enableFlight then "ON" else "OFF"}"
-    "-DARROW_FLIGHT_TESTING=${if enableFlight then "ON" else "OFF"}"
-    "-DARROW_S3=${if enableS3 then "ON" else "OFF"}"
-    "-DARROW_GCS=${if enableGcs then "ON" else "OFF"}"
+    "-DARROW_FLIGHT=${lib.boolToCMakeString enableFlight}"
+    "-DARROW_FLIGHT_TESTING=${lib.boolToCMakeString enableFlight}"
+    "-DARROW_S3=${lib.boolToCMakeString enableS3}"
+    "-DARROW_GCS=${lib.boolToCMakeString enableGcs}"
   ] ++ lib.optionals (!enableShared) [
     "-DARROW_TEST_LINKAGE=static"
   ] ++ lib.optionals stdenv.isDarwin [
diff --git a/pkgs/development/libraries/audio/rtaudio/default.nix b/pkgs/development/libraries/audio/rtaudio/default.nix
index 11305b3735be..9f07edfeed0c 100644
--- a/pkgs/development/libraries/audio/rtaudio/default.nix
+++ b/pkgs/development/libraries/audio/rtaudio/default.nix
@@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional coreaudioSupport CoreAudio;
 
   cmakeFlags = [
-    "-DRTAUDIO_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_PULSE=${if pulseaudioSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_JACK=${if jackSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_CORE=${if coreaudioSupport then "ON" else "OFF"}"
+    "-DRTAUDIO_API_ALSA=${lib.boolToCMakeString alsaSupport}"
+    "-DRTAUDIO_API_PULSE=${lib.boolToCMakeString pulseaudioSupport}"
+    "-DRTAUDIO_API_JACK=${lib.boolToCMakeString jackSupport}"
+    "-DRTAUDIO_API_CORE=${lib.boolToCMakeString coreaudioSupport}"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
index 0780d2978805..c9cfce9ba434 100644
--- a/pkgs/development/libraries/audio/rtmidi/default.nix
+++ b/pkgs/development/libraries/audio/rtmidi/default.nix
@@ -47,9 +47,9 @@ stdenv.mkDerivation rec {
     ++ lib.optionals coremidiSupport [ CoreMIDI CoreAudio CoreServices ];
 
   cmakeFlags = [
-    "-DRTMIDI_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
-    "-DRTMIDI_API_JACK=${if jackSupport then "ON" else "OFF"}"
-    "-DRTMIDI_API_CORE=${if coremidiSupport then "ON" else "OFF"}"
+    "-DRTMIDI_API_ALSA=${lib.boolToCMakeString alsaSupport}"
+    "-DRTMIDI_API_JACK=${lib.boolToCMakeString jackSupport}"
+    "-DRTMIDI_API_CORE=${lib.boolToCMakeString coremidiSupport}"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
index fb31f1e50abb..86e71dd310a6 100644
--- a/pkgs/development/libraries/cassandra-cpp-driver/default.nix
+++ b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
@@ -17,10 +17,9 @@
     nativeBuildInputs = [ cmake ];
     buildInputs = [ zlib libuv openssl.dev ];
 
-    cmakeFlags = lib.attrsets.mapAttrsToList
-      (name: value: "-DCASS_BUILD_${name}:BOOL=${if value then "ON" else "OFF"}") {
-        EXAMPLES = examples;
-      };
+    cmakeFlags = [
+      "-DCASS_BUILD_EXAMPLES:BOOL=${lib.boolToCMakeString examples}"
+    ];
 
     meta = with lib; {
       description = "DataStax CPP cassandra driver";
diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
index 9c2de74bea26..3436c68d69a0 100644
--- a/pkgs/development/libraries/catch2/3.nix
+++ b/pkgs/development/libraries/catch2/3.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DCATCH_DEVELOPMENT_BUILD=ON"
-    "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
+    "-DCATCH_BUILD_TESTING=${lib.boolToCMakeString doCheck}"
   ] ++ lib.optionals (stdenv.isDarwin && doCheck) [
     # test has a faulty path normalization technique that won't work in
     # our darwin build environment https://github.com/catchorg/Catch2/issues/1691
diff --git a/pkgs/development/libraries/cpptoml/default.nix b/pkgs/development/libraries/cpptoml/default.nix
index a3528444c6a1..f01b994a3d47 100644
--- a/pkgs/development/libraries/cpptoml/default.nix
+++ b/pkgs/development/libraries/cpptoml/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     # use libcxx via the Cmake find_package interface.
     # The default libcxx stdenv in llvmPackages doesn't provide
     # this and so will fail.
-    "-DENABLE_LIBCXX=${if libcxxCmakeModule then "ON" else "OFF"}"
+    "-DENABLE_LIBCXX=${lib.boolToCMakeString libcxxCmakeModule}"
     "-DCPPTOML_BUILD_EXAMPLES=OFF"
   ];
 
diff --git a/pkgs/development/libraries/draco/default.nix b/pkgs/development/libraries/draco/default.nix
index dfce8765062f..795ebb4ff1e1 100644
--- a/pkgs/development/libraries/draco/default.nix
+++ b/pkgs/development/libraries/draco/default.nix
@@ -12,9 +12,6 @@
 , tinygltf
 }:
 
-let
-  cmakeBool = b: if b then "ON" else "OFF";
-in
 stdenv.mkDerivation rec {
   version = "1.5.3";
   pname = "draco";
@@ -33,10 +30,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake python3 ];
 
   cmakeFlags = [
-    "-DDRACO_ANIMATION_ENCODING=${cmakeBool withAnimation}"
+    "-DDRACO_ANIMATION_ENCODING=${lib.boolToCMakeString withAnimation}"
     "-DDRACO_GOOGLETEST_PATH=${gtest}"
-    "-DBUILD_SHARED_LIBS=${cmakeBool true}"
-    "-DDRACO_TRANSCODER_SUPPORTED=${cmakeBool withTranscoder}"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DDRACO_TRANSCODER_SUPPORTED=${lib.boolToCMakeString withTranscoder}"
   ] ++ lib.optionals withTranscoder [
     "-DDRACO_EIGEN_PATH=${eigen}/include/eigen3"
     "-DDRACO_FILESYSTEM_PATH=${ghc_filesystem}"
diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
index 432e7626156b..5cb56beb2f21 100644
--- a/pkgs/development/libraries/drogon/default.nix
+++ b/pkgs/development/libraries/drogon/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
-    "-DBUILD_TESTING=${if doInstallCheck then "ON" else "OFF"}"
+    "-DBUILD_TESTING=${lib.boolToCMakeString doInstallCheck}"
     "-DBUILD_EXAMPLES=OFF"
   ];
 
diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index d4d45713de25..2b7fb6e26b3c 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -12,9 +12,6 @@
 , withOdbc ? false
 }:
 
-let
-  enableFeature = yes: if yes then "ON" else "OFF";
-in
 stdenv.mkDerivation rec {
   pname = "duckdb";
   version = "0.4.0";
@@ -47,10 +44,10 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DBUILD_EXCEL_EXTENSION=ON"
     "-DBUILD_FTS_EXTENSION=ON"
-    "-DBUILD_HTTPFS_EXTENSION=${enableFeature withHttpFs}"
+    "-DBUILD_HTTPFS_EXTENSION=${lib.boolToCMakeString withHttpFs}"
     "-DBUILD_ICU_EXTENSION=ON"
     "-DBUILD_JSON_EXTENSION=ON"
-    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
+    "-DBUILD_ODBC_DRIVER=${lib.boolToCMakeString withOdbc}"
     "-DBUILD_PARQUET_EXTENSION=ON"
     "-DBUILD_REST=ON"
     "-DBUILD_SUBSTRAIT_EXTENSION=ON"
@@ -58,7 +55,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_TPCE=ON"
     "-DBUILD_TPCH_EXTENSION=ON"
     "-DBUILD_VISUALIZER_EXTENSION=ON"
-    "-DJDBC_DRIVER=${enableFeature withJdbc}"
+    "-DJDBC_DRIVER=${lib.boolToCMakeString withJdbc}"
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
index b6d4cd29f7e1..11df9d62610d 100644
--- a/pkgs/development/libraries/eccodes/default.nix
+++ b/pkgs/development/libraries/eccodes/default.nix
@@ -40,10 +40,10 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DENABLE_PYTHON=${if enablePython then "ON" else "OFF"}"
+    "-DENABLE_PYTHON=${lib.boolToCMakeString enablePython}"
     "-DENABLE_PNG=ON"
-    "-DENABLE_ECCODES_THREADS=${if enablePosixThreads then "ON" else "OFF"}"
-    "-DENABLE_ECCODES_OMP_THREADS=${if enableOpenMPThreads then "ON" else "OFF"}"
+    "-DENABLE_ECCODES_THREADS=${lib.boolToCMakeString enablePosixThreads}"
+    "-DENABLE_ECCODES_OMP_THREADS=${lib.boolToCMakeString enableOpenMPThreads}"
   ];
 
   doCheck = true;
diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
index ec1715b005ff..46df04f38962 100644
--- a/pkgs/development/libraries/flann/default.nix
+++ b/pkgs/development/libraries/flann/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_EXAMPLES:BOOL=OFF"
     "-DBUILD_TESTS:BOOL=OFF"
     "-DBUILD_MATLAB_BINDINGS:BOOL=OFF"
-    "-DBUILD_PYTHON_BINDINGS:BOOL=${if enablePython then "ON" else "OFF"}"
+    "-DBUILD_PYTHON_BINDINGS:BOOL=${lib.boolToCMakeString enablePython}"
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
index 42e7c665f2b2..16e80b382099 100644
--- a/pkgs/development/libraries/flatbuffers/default.nix
+++ b/pkgs/development/libraries/flatbuffers/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DFLATBUFFERS_BUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
   ];
 
diff --git a/pkgs/development/libraries/fltk/common.nix b/pkgs/development/libraries/fltk/common.nix
index 426a85e6a220..9e2c735560c3 100644
--- a/pkgs/development/libraries/fltk/common.nix
+++ b/pkgs/development/libraries/fltk/common.nix
@@ -41,9 +41,6 @@
 , withShared ? true
 }:
 
-let
-  onOff = value: if value then "ON" else "OFF";
-in
 stdenv.mkDerivation rec {
   pname = "fltk";
   inherit version;
@@ -113,40 +110,40 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     # Common
-    "-DOPTION_BUILD_SHARED_LIBS=${onOff withShared}"
+    "-DOPTION_BUILD_SHARED_LIBS=${lib.boolToCMakeString withShared}"
     "-DOPTION_USE_SYSTEM_ZLIB=ON"
     "-DOPTION_USE_SYSTEM_LIBJPEG=ON"
     "-DOPTION_USE_SYSTEM_LIBPNG=ON"
 
     # X11
-    "-DOPTION_USE_XINERAMA=${onOff stdenv.hostPlatform.isLinux}"
-    "-DOPTION_USE_XFIXES=${onOff stdenv.hostPlatform.isLinux}"
-    "-DOPTION_USE_XCURSOR=${onOff stdenv.hostPlatform.isLinux}"
-    "-DOPTION_USE_XFT=${onOff stdenv.hostPlatform.isLinux}"
-    "-DOPTION_USE_XRENDER=${onOff stdenv.hostPlatform.isLinux}"
-    "-DOPTION_USE_XDBE=${onOff stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XINERAMA=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XFIXES=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XCURSOR=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XFT=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XRENDER=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
+    "-DOPTION_USE_XDBE=${lib.boolToCMakeString stdenv.hostPlatform.isLinux}"
 
     # GL
-    "-DOPTION_USE_GL=${onOff withGL}"
+    "-DOPTION_USE_GL=${lib.boolToCMakeString withGL}"
     "-DOpenGL_GL_PREFERENCE=GLVND"
 
     # Cairo
-    "-DOPTION_CAIRO=${onOff withCairo}"
-    "-DOPTION_CAIROEXT=${onOff withCairo}"
+    "-DOPTION_CAIRO=${lib.boolToCMakeString withCairo}"
+    "-DOPTION_CAIROEXT=${lib.boolToCMakeString withCairo}"
 
     # Pango
-    "-DOPTION_USE_PANGO=${onOff withPango}"
+    "-DOPTION_USE_PANGO=${lib.boolToCMakeString withPango}"
 
     # Examples & Tests
-    "-DFLTK_BUILD_EXAMPLES=${onOff withExamples}"
-    "-DFLTK_BUILD_TEST=${onOff withExamples}"
+    "-DFLTK_BUILD_EXAMPLES=${lib.boolToCMakeString withExamples}"
+    "-DFLTK_BUILD_TEST=${lib.boolToCMakeString withExamples}"
 
     # Docs
-    "-DOPTION_BUILD_HTML_DOCUMENTATION=${onOff withDocs}"
+    "-DOPTION_BUILD_HTML_DOCUMENTATION=${lib.boolToCMakeString withDocs}"
     "-DOPTION_BUILD_PDF_DOCUMENTATION=OFF"
-    "-DOPTION_INSTALL_HTML_DOCUMENTATION=${onOff withDocs}"
+    "-DOPTION_INSTALL_HTML_DOCUMENTATION=${lib.boolToCMakeString withDocs}"
     "-DOPTION_INSTALL_PDF_DOCUMENTATION=OFF"
-    "-DOPTION_INCLUDE_DRIVER_DOCUMENTATION=${onOff withDocs}"
+    "-DOPTION_INCLUDE_DRIVER_DOCUMENTATION=${lib.boolToCMakeString withDocs}"
 
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index bec7860223af..911c4ed64953 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -22,7 +22,7 @@ let
       nativeBuildInputs = [ cmake ];
 
       cmakeFlags = [
-        "-DBUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"
+        "-DBUILD_SHARED_LIBS=${lib.boolToCMakeString enableShared}"
       ];
 
       doCheck = true;
diff --git a/pkgs/development/libraries/gflags/default.nix b/pkgs/development/libraries/gflags/default.nix
index a690d8f2e154..66f644972c55 100644
--- a/pkgs/development/libraries/gflags/default.nix
+++ b/pkgs/development/libraries/gflags/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   preConfigure = "rm BUILD";
 
   cmakeFlags = [
-    "-DGFLAGS_BUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"
+    "-DGFLAGS_BUILD_SHARED_LIBS=${lib.boolToCMakeString enableShared}"
     "-DGFLAGS_BUILD_STATIC_LIBS=ON"
   ];
 
diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
index d4c836b6912e..bdf3e41e9a38 100644
--- a/pkgs/development/libraries/glm/default.nix
+++ b/pkgs/development/libraries/glm/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=OFF"
     "-DBUILD_STATIC_LIBS=OFF"
-    "-DGLM_TEST_ENABLE=${if doCheck then "ON" else "OFF"}"
+    "-DGLM_TEST_ENABLE=${lib.boolToCMakeString doCheck}"
   ];
 
   doCheck = true;
diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
index a8591f40ee98..63d257e0604b 100644
--- a/pkgs/development/libraries/intel-media-sdk/default.nix
+++ b/pkgs/development/libraries/intel-media-sdk/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_SAMPLES=OFF"
-    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DBUILD_TESTS=${lib.boolToCMakeString doCheck}"
     "-DUSE_SYSTEM_GTEST=ON"
   ];
 
diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
index 30c9e294ecc8..0e6c65bfee32 100644
--- a/pkgs/development/libraries/libftdi/1.x.nix
+++ b/pkgs/development/libraries/libftdi/1.x.nix
@@ -17,7 +17,6 @@
 
 let
   inherit (lib) optionals optionalString;
-  onOff = a: if a then "ON" else "OFF";
 in
 stdenv.mkDerivation rec {
   pname = "libftdi";
@@ -38,11 +37,11 @@ stdenv.mkDerivation rec {
     ++ optionals pythonSupport [ python3 ];
 
   cmakeFlags = [
-    "-DFTDIPP=${onOff cppSupport}"
-    "-DBUILD_TESTS=${onOff cppSupport}"
-    "-DLINK_PYTHON_LIBRARY=${onOff pythonSupport}"
-    "-DPYTHON_BINDINGS=${onOff pythonSupport}"
-    "-DDOCUMENTATION=${onOff docSupport}"
+    "-DFTDIPP=${lib.boolToCMakeString cppSupport}"
+    "-DBUILD_TESTS=${lib.boolToCMakeString cppSupport}"
+    "-DLINK_PYTHON_LIBRARY=${lib.boolToCMakeString pythonSupport}"
+    "-DPYTHON_BINDINGS=${lib.boolToCMakeString pythonSupport}"
+    "-DDOCUMENTATION=${lib.boolToCMakeString docSupport}"
   ];
 
   propagatedBuildInputs = [ libusb1 ];
diff --git a/pkgs/development/libraries/libvgm/default.nix b/pkgs/development/libraries/libvgm/default.nix
index 43b145be62bf..d287cffa0aa4 100644
--- a/pkgs/development/libraries/libvgm/default.nix
+++ b/pkgs/development/libraries/libvgm/default.nix
@@ -38,7 +38,6 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 let
   inherit (lib) optional optionals;
-  onOff = val: if val then "ON" else "OFF";
 in
 stdenv.mkDerivation rec {
   pname = "libvgm";
@@ -75,33 +74,33 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DBUILD_LIBAUDIO=${onOff enableAudio}"
-    "-DBUILD_LIBEMU=${onOff enableEmulation}"
-    "-DBUILD_LIBPLAYER=${onOff enableLibplayer}"
-    "-DBUILD_TESTS=${onOff enableTools}"
-    "-DBUILD_PLAYER=${onOff enableTools}"
-    "-DBUILD_VGM2WAV=${onOff enableTools}"
+    "-DBUILD_LIBAUDIO=${lib.boolToCMakeString enableAudio}"
+    "-DBUILD_LIBEMU=${lib.boolToCMakeString enableEmulation}"
+    "-DBUILD_LIBPLAYER=${lib.boolToCMakeString enableLibplayer}"
+    "-DBUILD_TESTS=${lib.boolToCMakeString enableTools}"
+    "-DBUILD_PLAYER=${lib.boolToCMakeString enableTools}"
+    "-DBUILD_VGM2WAV=${lib.boolToCMakeString enableTools}"
     "-DLIBRARY_TYPE=${if enableShared then "SHARED" else "STATIC"}"
     "-DUSE_SANITIZERS=ON"
   ] ++ optionals enableAudio [
-    "-DAUDIODRV_WAVEWRITE=${onOff withWaveWrite}"
-    "-DAUDIODRV_WINMM=${onOff withWinMM}"
-    "-DAUDIODRV_DSOUND=${onOff withDirectSound}"
-    "-DAUDIODRV_XAUDIO2=${onOff withXAudio2}"
-    "-DAUDIODRV_WASAPI=${onOff withWASAPI}"
-    "-DAUDIODRV_OSS=${onOff withOSS}"
-    "-DAUDIODRV_SADA=${onOff withSADA}"
-    "-DAUDIODRV_ALSA=${onOff withALSA}"
-    "-DAUDIODRV_PULSE=${onOff withPulseAudio}"
-    "-DAUDIODRV_APPLE=${onOff withCoreAudio}"
-    "-DAUDIODRV_LIBAO=${onOff withLibao}"
+    "-DAUDIODRV_WAVEWRITE=${lib.boolToCMakeString withWaveWrite}"
+    "-DAUDIODRV_WINMM=${lib.boolToCMakeString withWinMM}"
+    "-DAUDIODRV_DSOUND=${lib.boolToCMakeString withDirectSound}"
+    "-DAUDIODRV_XAUDIO2=${lib.boolToCMakeString withXAudio2}"
+    "-DAUDIODRV_WASAPI=${lib.boolToCMakeString withWASAPI}"
+    "-DAUDIODRV_OSS=${lib.boolToCMakeString withOSS}"
+    "-DAUDIODRV_SADA=${lib.boolToCMakeString withSADA}"
+    "-DAUDIODRV_ALSA=${lib.boolToCMakeString withALSA}"
+    "-DAUDIODRV_PULSE=${lib.boolToCMakeString withPulseAudio}"
+    "-DAUDIODRV_APPLE=${lib.boolToCMakeString withCoreAudio}"
+    "-DAUDIODRV_LIBAO=${lib.boolToCMakeString withLibao}"
   ] ++ optionals enableEmulation ([
-    "-DSNDEMU__ALL=${onOff withAllEmulators}"
+    "-DSNDEMU__ALL=${lib.boolToCMakeString withAllEmulators}"
   ] ++ optionals (!withAllEmulators)
     (lib.lists.forEach emulators (x: "-DSNDEMU_${x}=ON"))
   ) ++ optionals enableTools [
     "-DUTIL_CHARCNV_ICONV=ON"
-    "-DUTIL_CHARCNV_WINAPI=${onOff stdenv.hostPlatform.isWindows}"
+    "-DUTIL_CHARCNV_WINAPI=${lib.boolToCMakeString stdenv.hostPlatform.isWindows}"
   ];
 
   passthru.updateScript = unstableGitUpdater {
diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
index ec4df7927f2b..0ef4316092a9 100644
--- a/pkgs/development/libraries/nlohmann_json/default.nix
+++ b/pkgs/development/libraries/nlohmann_json/default.nix
@@ -24,7 +24,7 @@ in stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
-    "-DBuildTests=${if finalAttrs.doCheck then "ON" else "OFF"}"
+    "-DBuildTests=${lib.boolToCMakeString finalAttrs.doCheck}"
     "-DJSON_MultipleHeaders=ON"
   ] ++ lib.optional finalAttrs.doCheck "-DJSON_TestDataDirectory=${testData}";
 
diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 00c595d1d2da..50b0a0dfd9bd 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -139,9 +139,7 @@ let
     ln -s "${extra.src}/${name}" "${extra.dst}/${md5}-${name}"
   '') extra.files);
 
-  opencvFlag = name: enabled: "-DWITH_${name}=${printEnabled enabled}";
-
-  printEnabled = enabled : if enabled then "ON" else "OFF";
+  mkFlag = name: enabled: "-DWITH_${name}=${lib.boolToCMakeString enabled}";
 in
 
 stdenv.mkDerivation {
@@ -228,21 +226,21 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DWITH_OPENMP=ON"
-    "-DBUILD_PROTOBUF=${printEnabled (!useSystemProtobuf)}"
-    "-DPROTOBUF_UPDATE_FILES=${printEnabled useSystemProtobuf}"
-    "-DOPENCV_ENABLE_NONFREE=${printEnabled enableUnfree}"
+    "-DBUILD_PROTOBUF=${lib.boolToCMakeString (!useSystemProtobuf)}"
+    "-DPROTOBUF_UPDATE_FILES=${lib.boolToCMakeString useSystemProtobuf}"
+    "-DOPENCV_ENABLE_NONFREE=${lib.boolToCMakeString enableUnfree}"
     "-DBUILD_TESTS=OFF"
     "-DBUILD_PERF_TESTS=OFF"
-    "-DBUILD_DOCS=${printEnabled enableDocs}"
-    (opencvFlag "IPP" enableIpp)
-    (opencvFlag "TIFF" enableTIFF)
-    (opencvFlag "WEBP" enableWebP)
-    (opencvFlag "JPEG" enableJPEG)
-    (opencvFlag "PNG" enablePNG)
-    (opencvFlag "OPENEXR" enableEXR)
-    (opencvFlag "CUDA" enableCuda)
-    (opencvFlag "CUBLAS" enableCuda)
-    (opencvFlag "TBB" enableTbb)
+    "-DBUILD_DOCS=${lib.boolToCMakeString enableDocs}"
+    (mkFlag "IPP" enableIpp)
+    (mkFlag "TIFF" enableTIFF)
+    (mkFlag "WEBP" enableWebP)
+    (mkFlag "JPEG" enableJPEG)
+    (mkFlag "PNG" enablePNG)
+    (mkFlag "OPENEXR" enableEXR)
+    (mkFlag "CUDA" enableCuda)
+    (mkFlag "CUBLAS" enableCuda)
+    (mkFlag "TBB" enableTbb)
   ] ++ lib.optionals enableCuda [
     "-DCUDA_FAST_MATH=ON"
     "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index ce7f98223357..0a7c7c4ba40b 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -205,9 +205,7 @@ let
     ln -s "${extra.src}" "${extra.dst}/${extra.md5}-${extra.name}"
   '';
 
-  opencvFlag = name: enabled: "-DWITH_${name}=${printEnabled enabled}";
-
-  printEnabled = enabled: if enabled then "ON" else "OFF";
+  mkFlag = name: enabled: "-DWITH_${name}=${lib.boolToCMakeString enabled}";
 in
 
 stdenv.mkDerivation {
@@ -297,24 +295,24 @@ stdenv.mkDerivation {
     "-DBUILD_PROTOBUF=OFF"
     "-DProtobuf_PROTOC_EXECUTABLE=${lib.getExe buildPackages.protobuf}"
     "-DPROTOBUF_UPDATE_FILES=ON"
-    "-DOPENCV_ENABLE_NONFREE=${printEnabled enableUnfree}"
+    "-DOPENCV_ENABLE_NONFREE=${lib.boolToCMakeString enableUnfree}"
     "-DBUILD_TESTS=OFF"
     "-DBUILD_PERF_TESTS=OFF"
-    "-DBUILD_DOCS=${printEnabled enableDocs}"
+    "-DBUILD_DOCS=${lib.boolToCMakeString enableDocs}"
     # "OpenCV disables pkg-config to avoid using of host libraries. Consider using PKG_CONFIG_LIBDIR to specify target SYSROOT"
     # but we have proper separation of build and host libs :), fixes cross
     "-DOPENCV_ENABLE_PKG_CONFIG=ON"
-    (opencvFlag "IPP" enableIpp)
-    (opencvFlag "TIFF" enableTIFF)
-    (opencvFlag "WEBP" enableWebP)
-    (opencvFlag "JPEG" enableJPEG)
-    (opencvFlag "PNG" enablePNG)
-    (opencvFlag "OPENEXR" enableEXR)
-    (opencvFlag "OPENJPEG" enableJPEG2000)
+    (mkFlag "IPP" enableIpp)
+    (mkFlag "TIFF" enableTIFF)
+    (mkFlag "WEBP" enableWebP)
+    (mkFlag "JPEG" enableJPEG)
+    (mkFlag "PNG" enablePNG)
+    (mkFlag "OPENEXR" enableEXR)
+    (mkFlag "OPENJPEG" enableJPEG2000)
     "-DWITH_JASPER=OFF" # OpenCV falls back to a vendored copy of Jasper when OpenJPEG is disabled
-    (opencvFlag "CUDA" enableCuda)
-    (opencvFlag "CUBLAS" enableCuda)
-    (opencvFlag "TBB" enableTbb)
+    (mkFlag "CUDA" enableCuda)
+    (mkFlag "CUBLAS" enableCuda)
+    (mkFlag "TBB" enableTbb)
   ] ++ lib.optionals enableCuda [
     "-DCUDA_FAST_MATH=ON"
     "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index 73b0874dde5a..8c8b0871f345 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -13,8 +13,7 @@
 }:
 
 let
-  opencvFlag = name: enabled: "-DWITH_${name}=${if enabled then "ON" else "OFF"}";
-
+  mkFlag = name: enabled: "-DWITH_${name}=${lib.boolToCMakeString enabled}";
 in
 
 stdenv.mkDerivation rec {
@@ -59,11 +58,11 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = lib.optionalString enableEXR "-I${ilmbase.dev}/include/OpenEXR";
 
   cmakeFlags = [
-    (opencvFlag "TIFF" enableTIFF)
-    (opencvFlag "JPEG" enableJPEG)
-    (opencvFlag "PNG" enablePNG)
-    (opencvFlag "OPENEXR" enableEXR)
-    (opencvFlag "GSTREAMER" enableGStreamer)
+    (mkFlag "TIFF" enableTIFF)
+    (mkFlag "JPEG" enableJPEG)
+    (mkFlag "PNG" enablePNG)
+    (mkFlag "OPENEXR" enableEXR)
+    (mkFlag "GSTREAMER" enableGStreamer)
   ] ++ lib.optional (!enableUnfree) "-DBUILD_opencv_nonfree=OFF";
 
   hardeningDisable = [ "bindnow" "relro" ];
diff --git a/pkgs/development/libraries/openhmd/default.nix b/pkgs/development/libraries/openhmd/default.nix
index ce0630bee62f..ce4845792737 100644
--- a/pkgs/development/libraries/openhmd/default.nix
+++ b/pkgs/development/libraries/openhmd/default.nix
@@ -9,8 +9,6 @@
 , withExamples ? true
 }:
 
-let examplesOnOff = if withExamples then "ON" else "OFF"; in
-
 stdenv.mkDerivation rec {
   pname = "openhmd";
   version = "0.3.0";
@@ -34,8 +32,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_BOTH_STATIC_SHARED_LIBS=ON"
-    "-DOPENHMD_EXAMPLE_SIMPLE=${examplesOnOff}"
-    "-DOPENHMD_EXAMPLE_SDL=${examplesOnOff}"
+    "-DOPENHMD_EXAMPLE_SIMPLE=${lib.boolToCMakeString withExamples}"
+    "-DOPENHMD_EXAMPLE_SDL=${lib.boolToCMakeString withExamples}"
     "-DOpenGL_GL_PREFERENCE=GLVND"
 
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index b26738c9ea15..f57ba1c9d443 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -18,7 +18,7 @@ assert (openjpegJarSupport || jpipLibSupport) -> jdk != null;
 
 let
   inherit (lib) optional optionals;
-  mkFlag = optSet: flag: "-D${flag}=${if optSet then "ON" else "OFF"}";
+  mkFlag = optSet: flag: "-D${flag}=${lib.boolToCMakeString optSet}";
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 3315e5a535ae..46180f45001c 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -59,16 +59,16 @@ stdenv.mkDerivation rec {
     "-DGEANT4_INSTALL_DATA=OFF"
     "-DGEANT4_USE_GDML=ON"
     "-DGEANT4_USE_G3TOG4=ON"
-    "-DGEANT4_USE_QT=${if enableQt then "ON" else "OFF"}"
-    "-DGEANT4_USE_XM=${if enableXM then "ON" else "OFF"}"
-    "-DGEANT4_USE_OPENGL_X11=${if enableOpenGLX11 then "ON" else "OFF"}"
-    "-DGEANT4_USE_INVENTOR=${if enableInventor then "ON" else "OFF"}"
-    "-DGEANT4_USE_PYTHON=${if enablePython then "ON" else "OFF"}"
-    "-DGEANT4_USE_RAYTRACER_X11=${if enableRaytracerX11 then "ON" else "OFF"}"
+    "-DGEANT4_USE_QT=${lib.boolToCMakeString enableQt}"
+    "-DGEANT4_USE_XM=${lib.boolToCMakeString enableXM}"
+    "-DGEANT4_USE_OPENGL_X11=${lib.boolToCMakeString enableOpenGLX11}"
+    "-DGEANT4_USE_INVENTOR=${lib.boolToCMakeString enableInventor}"
+    "-DGEANT4_USE_PYTHON=${lib.boolToCMakeString enablePython}"
+    "-DGEANT4_USE_RAYTRACER_X11=${lib.boolToCMakeString enableRaytracerX11}"
     "-DGEANT4_USE_SYSTEM_CLHEP=ON"
     "-DGEANT4_USE_SYSTEM_EXPAT=ON"
     "-DGEANT4_USE_SYSTEM_ZLIB=ON"
-    "-DGEANT4_BUILD_MULTITHREADED=${if enableMultiThreading then "ON" else "OFF"}"
+    "-DGEANT4_BUILD_MULTITHREADED=${lib.boolToCMakeString enableMultiThreading}"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DXQuartzGL_INCLUDE_DIR=${libGL.dev}/include"
     "-DXQuartzGL_gl_LIBRARY=${libGL}/lib/libGL.dylib"
diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
index c3171c589ee4..7b8381f723aa 100644
--- a/pkgs/development/libraries/physics/hepmc3/default.nix
+++ b/pkgs/development/libraries/physics/hepmc3/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withPython python;
 
   cmakeFlags = [
-    "-DHEPMC3_ENABLE_PYTHON=${if withPython then "ON" else "OFF"}"
+    "-DHEPMC3_ENABLE_PYTHON=${lib.boolToCMakeString withPython}"
   ] ++ lib.optionals withPython [
     "-DHEPMC3_PYTHON_VERSIONS=${if python.isPy3k then "3.X" else "2.X"}"
     "-DHEPMC3_Python_SITEARCH${pythonVersion}=${placeholder "out"}/${python.sitePackages}"
diff --git a/pkgs/development/libraries/pugixml/default.nix b/pkgs/development/libraries/pugixml/default.nix
index 73d890e03a41..36c5736b3c65 100644
--- a/pkgs/development/libraries/pugixml/default.nix
+++ b/pkgs/development/libraries/pugixml/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_TESTS=ON"
-    "-DBUILD_SHARED_LIBS=${if shared then "ON" else "OFF"}"
+    "-DBUILD_SHARED_LIBS=${lib.boolToCMakeString shared}"
   ];
 
   checkInputs = [ check ];
diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index f2d5e29f6a4a..3c97a8929664 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -65,8 +65,8 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DFAISS_ENABLE_GPU=${if cudaSupport then "ON" else "OFF"}"
-    "-DFAISS_ENABLE_PYTHON=${if pythonSupport then "ON" else "OFF"}"
+    "-DFAISS_ENABLE_GPU=${lib.boolToCMakeString cudaSupport}"
+    "-DFAISS_ENABLE_PYTHON=${lib.boolToCMakeString pythonSupport}"
     "-DFAISS_OPT_LEVEL=${optLevel}"
   ] ++ lib.optionals cudaSupport [
     "-DCMAKE_CUDA_ARCHITECTURES=${lib.concatStringsSep ";" cudaCapabilities}"
diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 9c61ef70624d..d0b678d5fbf5 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -20,8 +20,8 @@ let
       propagatedBuildInputs = lib.optional (lib.versionAtLeast version "1.3") fmt_8;
 
       cmakeFlags = [
-        "-DSPDLOG_BUILD_SHARED=${if staticBuild then "OFF" else "ON"}"
-        "-DSPDLOG_BUILD_STATIC=${if staticBuild then "ON" else "OFF"}"
+        "-DSPDLOG_BUILD_SHARED=${lib.boolToCMakeString (!staticBuild)}"
+        "-DSPDLOG_BUILD_STATIC=${lib.boolToCMakeString staticBuild}"
         "-DSPDLOG_BUILD_EXAMPLE=OFF"
         "-DSPDLOG_BUILD_BENCH=OFF"
         "-DSPDLOG_BUILD_TESTS=ON"
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 77cd8985c67a..6d0eb020a527 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -186,14 +186,12 @@ stdenv.mkDerivation rec {
     libsoup
   ];
 
-  cmakeFlags = let
-    cmakeBool = x: if x then "ON" else "OFF";
-  in [
+  cmakeFlags = [
     "-DENABLE_INTROSPECTION=ON"
     "-DPORT=GTK"
     "-DUSE_LIBHYPHEN=OFF"
-    "-DUSE_SOUP2=${cmakeBool (lib.versions.major libsoup.version == "2")}"
-    "-DUSE_LIBSECRET=${cmakeBool withLibsecret}"
+    "-DUSE_SOUP2=${lib.boolToCMakeString (lib.versions.major libsoup.version == "2")}"
+    "-DUSE_LIBSECRET=${lib.boolToCMakeString withLibsecret}"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DENABLE_GAMEPAD=OFF"
     "-DENABLE_GTKDOC=OFF"
diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index cd78af010aae..94d6b32d7077 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -25,7 +25,7 @@ in buildPythonPackage rec {
   '';
 
   HDF5_DIR = "${hdf5}";
-  HDF5_MPI = if mpiSupport then "ON" else "OFF";
+  HDF5_MPI = lib.boolToCMakeString mpiSupport;
 
   postConfigure = ''
     # Needed to run the tests reliably. See:
diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index f726340b7c88..6d7d1c031eac 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -11,7 +11,6 @@ let components = {
      md = true;
      metal = true;
    };
-   onOffBool = b: if b then "ON" else "OFF";
    withMPI = (mpi != null);
 in
 stdenv.mkDerivation rec {
@@ -35,19 +34,15 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
   cmakeFlags = [
-       "-DENABLE_MPI=${onOffBool withMPI}"
-       "-DBUILD_CGCMM=${onOffBool components.cgcmm}"
-       "-DBUILD_DEPRECIATED=${onOffBool components.depreciated}"
-       "-DBUILD_HPMC=${onOffBool components.hpmc}"
-       "-DBUILD_MD=${onOffBool components.md}"
-       "-DBUILD_METAL=${onOffBool components.metal}"
+    "-DENABLE_MPI=${lib.boolToCMakeString withMPI}"
+    "-DBUILD_CGCMM=${lib.boolToCMakeString components.cgcmm}"
+    "-DBUILD_DEPRECIATED=${lib.boolToCMakeString components.depreciated}"
+    "-DBUILD_HPMC=${lib.boolToCMakeString components.hpmc}"
+    "-DBUILD_MD=${lib.boolToCMakeString components.md}"
+    "-DBUILD_METAL=${lib.boolToCMakeString components.metal}"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${python.sitePackages}"
   ];
 
-  preConfigure = ''
-    # Since we can't expand $out in `cmakeFlags`
-    cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_PREFIX=$out/${python.sitePackages}"
-  '';
-
   # tests fail but have tested that package runs properly
   doCheck = false;
   checkTarget = "test";
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 0bdc6514cf7e..66975a3ee7f2 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -130,9 +130,9 @@ stdenv.mkDerivation rec {
     "-DCMAKE_RANLIB=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
     "-DCMAKE_STRIP=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip"
 
-    "-DCMAKE_USE_OPENSSL=${if useOpenSSL then "ON" else "OFF"}"
+    "-DCMAKE_USE_OPENSSL=${lib.boolToCMakeString useOpenSSL}"
     # Avoid depending on frameworks.
-    "-DBUILD_CursesDialog=${if cursesUI then "ON" else "OFF"}"
+    "-DBUILD_CursesDialog=${lib.boolToCMakeString cursesUI}"
   ];
 
   # make install attempts to use the just-built cmake
diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index 17be341f4499..bfbdb5219827 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -43,8 +43,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DCLANG_RESOURCE_DIR=${libclang.dev}/"
-    "-DSPHINX_HTML=${if withHTML then "ON" else "OFF"}"
-    "-DSPHINX_MAN=${if withManual then "ON" else "OFF"}"
+    "-DSPHINX_HTML=${lib.boolToCMakeString withHTML}"
+    "-DSPHINX_MAN=${lib.boolToCMakeString withManual}"
   ];
 
   # 97% tests passed, 97 tests failed out of 2881
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
index 7efb61e98a9f..9e5f3f49f650 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
@@ -654,7 +654,7 @@ lib.composeManyExtensions [
               ;
               preBuild = if mpiSupport then "export CC=${mpi}/bin/mpicc" else "";
               HDF5_DIR = "${pkgs.hdf5}";
-              HDF5_MPI = if mpiSupport then "ON" else "OFF";
+              HDF5_MPI = lib.boolToCMakeString mpiSupport;
               # avoid strict pinning of numpy
               postPatch = ''
                 substituteInPlace setup.py \
diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index 36ab2bfe58d3..80b46c524158 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -42,8 +42,6 @@
 with lib;
 
 let
-  boolToCMake = b: if b then "ON" else "OFF";
-
   irrlichtmtInput = irrlichtmt.override { inherit withTouchSupport; };
 
   generic = { version, rev ? version, sha256, dataRev ? version, dataSha256, buildClient ? true, buildServer ? false }: let
@@ -68,8 +66,8 @@ let
 
     cmakeFlags = [
       "-G Ninja"
-      "-DBUILD_CLIENT=${boolToCMake buildClient}"
-      "-DBUILD_SERVER=${boolToCMake buildServer}"
+      "-DBUILD_CLIENT=${lib.boolToCMakeString buildClient}"
+      "-DBUILD_SERVER=${lib.boolToCMakeString buildServer}"
       "-DENABLE_GETTEXT=1"
       "-DENABLE_SPATIAL=1"
       "-DENABLE_SYSTEM_JSONCPP=1"
diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
index 248db620fe11..50de347f3f39 100644
--- a/pkgs/games/super-tux-kart/default.nix
+++ b/pkgs/games/super-tux-kart/default.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ OpenAL IOKit Cocoa libsamplerate ];
 
   cmakeFlags = [
-    "-DBUILD_RECORDER=${if (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) then "ON" else "OFF"}"
+    "-DBUILD_RECORDER=${lib.boolToCMakeString (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux)}"
     "-DUSE_SYSTEM_ANGELSCRIPT=ON"
     "-DCHECK_ASSETS=OFF"
     "-DUSE_SYSTEM_WIIUSE=ON"
diff --git a/pkgs/os-specific/linux/read-edid/default.nix b/pkgs/os-specific/linux/read-edid/default.nix
index 6e040d3cbffb..bdddf289f6af 100644
--- a/pkgs/os-specific/linux/read-edid/default.nix
+++ b/pkgs/os-specific/linux/read-edid/default.nix
@@ -18,8 +18,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optional stdenv.hostPlatform.isx86 libx86;
 
-  cmakeFlags = [ "-DCLASSICBUILD=${if stdenv.hostPlatform.isx86 then "ON" else "OFF"}" ];
-
+  cmakeFlags = [ "-DCLASSICBUILD=${lib.boolToCMakeString stdenv.hostPlatform.isx86}" ];
 
   meta = with lib; {
     description = "Tool for reading and parsing EDID data from monitors";
diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
index 5ef0b0b0ea7f..4ba32facc0c1 100644
--- a/pkgs/os-specific/linux/tiscamera/default.nix
+++ b/pkgs/os-specific/linux/tiscamera/default.nix
@@ -101,12 +101,12 @@ stdenv.mkDerivation rec {
     "-DTCAM_BUILD_V4L2=ON"
     "-DTCAM_BUILD_LIBUSB=ON"
     "-DTCAM_BUILD_TESTS=ON"
-    "-DTCAM_BUILD_ARAVIS=${if withAravis then "ON" else "OFF"}"
-    "-DTCAM_BUILD_DOCUMENTATION=${if withDoc then "ON" else "OFF"}"
-    "-DTCAM_BUILD_WITH_GUI=${if withGui then "ON" else "OFF"}"
+    "-DTCAM_BUILD_ARAVIS=${lib.boolToCMakeString withAravis}"
+    "-DTCAM_BUILD_DOCUMENTATION=${lib.boolToCMakeString withDoc}"
+    "-DTCAM_BUILD_WITH_GUI=${lib.boolToCMakeString withGui}"
     "-DTCAM_DOWNLOAD_MESON=OFF"
     "-DTCAM_INTERNAL_ARAVIS=OFF"
-    "-DTCAM_ARAVIS_USB_VISION=${if withAravis && withAravisUsbVision then "ON" else "OFF"}"
+    "-DTCAM_ARAVIS_USB_VISION=${lib.boolToCMakeString (withAravis && withAravisUsbVision)}"
     "-DTCAM_INSTALL_FORCE_PREFIX=ON"
   ];
 
diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
index 55a5024297ec..1514c40d8b86 100644
--- a/pkgs/servers/gerbera/default.nix
+++ b/pkgs/servers/gerbera/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     # systemd service will be generated alongside the service
     "-DWITH_SYSTEMD=OFF"
-  ] ++ map (e: "-DWITH_${e.name}=${if e.enable then "ON" else "OFF"}") options;
+  ] ++ map (e: "-DWITH_${e.name}=${lib.boolToCMakeString e.enable}") options;
 
   nativeBuildInputs = [ cmake pkg-config ];
 
diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index 643e505d794b..50ee361e3821 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = let
-    mkFeatureFlag = label: value: "-DICINGA2_WITH_${label}=${if value then "ON" else "OFF"}";
+    mkFeatureFlag = label: value: "-DICINGA2_WITH_${label}=${lib.boolToCMakeString value}";
   in [
     # Paths
     "-DCMAKE_INSTALL_SYSCONFDIR=etc"
diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index d9f1892beca9..32032e00e78f 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -40,8 +40,8 @@ let
       # do not set GCC's -march=xxx based on builder's /proc/cpuinfo
       "-DUSE_OPTIMIZE_FOR_ARCHITECTURE=OFF"
       # also avoid using builder's /proc/cpuinfo
-      "-DHAVE_SSE42=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
-      "-DASM_OPTIMIZATIONS=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
+      "-DHAVE_SSE42=${lib.boolToCMakeString stdenv.hostPlatform.sse4_2Support}"
+      "-DASM_OPTIMIZATIONS=${lib.boolToCMakeString stdenv.hostPlatform.sse4_2Support}"
     ];
 
     meta = with lib; {
diff --git a/pkgs/servers/uhub/default.nix b/pkgs/servers/uhub/default.nix
index df76789f9086..e171c836e059 100644
--- a/pkgs/servers/uhub/default.nix
+++ b/pkgs/servers/uhub/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DSYSTEMD_SUPPORT=ON"
-    "-DSSL_SUPPORT=${if tlsSupport then "ON" else "OFF"}"
+    "-DSSL_SUPPORT=${lib.boolToCMakeString tlsSupport}"
   ];
 
   meta = with lib; {
diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
index 0b337f613366..7b490fd347cd 100644
--- a/pkgs/tools/compression/zfp/default.nix
+++ b/pkgs/tools/compression/zfp/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
     ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
     ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
-    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);
+    ++ ([ "-DBUILD_UTILITIES=${lib.boolToCMakeString enableUtilities}" ]);
 
   preCheck = lib.optional targetPlatform.isDarwin ''
     export DYLD_LIBRARY_PATH="$out/lib:$DYLD_LIBRARY_PATH"
diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 87d499614bff..6ce683da65e7 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";
 
   cmakeFlags = lib.attrsets.mapAttrsToList
-    (name: value: "-DZSTD_${name}:BOOL=${if value then "ON" else "OFF"}") {
+    (name: value: "-DZSTD_${name}:BOOL=${lib.boolToCMakeString value}") {
       BUILD_SHARED = !static;
       BUILD_STATIC = static;
       BUILD_CONTRIB = buildContrib;
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 73e9dd1f01fa..9916b44b9847 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -203,7 +203,7 @@ in rec {
       # TODO breaks with sandbox, tries to download stuff with npm
       "-DWITH_MGR_DASHBOARD_FRONTEND=OFF"
       # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
-      ''-DWITH_XFS=${if optLibxfs != null then "ON" else "OFF"}''
+      ''-DWITH_XFS=${lib.boolToCMakeString (optLibxfs != null)}''
     ] ++ lib.optional stdenv.isLinux "-DWITH_SYSTEM_LIBURING=ON";
 
     postFixup = ''
diff --git a/pkgs/tools/inputmethods/fcitx/unwrapped.nix b/pkgs/tools/inputmethods/fcitx/unwrapped.nix
index e9d7f0765b7b..43822a4087fe 100644
--- a/pkgs/tools/inputmethods/fcitx/unwrapped.nix
+++ b/pkgs/tools/inputmethods/fcitx/unwrapped.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_OPENCC=OFF"
     "-DENABLE_PRESAGE=OFF"
     "-DENABLE_XDGAUTOSTART=OFF"
-    "-DENABLE_PINYIN=${if withPinyin then "ON" else "OFF"}"
+    "-DENABLE_PINYIN=${lib.boolToCMakeString withPinyin}"
     "-DENABLE_TABLE=ON"
     "-DENABLE_SPELL=ON"
     "-DENABLE_QT_GUI=ON"
diff --git a/pkgs/tools/networking/p2p/amule/default.nix b/pkgs/tools/networking/p2p/amule/default.nix
index 9431da7cf468..74de860b3710 100644
--- a/pkgs/tools/networking/p2p/amule/default.nix
+++ b/pkgs/tools/networking/p2p/amule/default.nix
@@ -49,10 +49,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional client libX11;
 
   cmakeFlags = [
-    "-DBUILD_MONOLITHIC=${if monolithic then "ON" else "OFF"}"
-    "-DBUILD_DAEMON=${if enableDaemon then "ON" else "OFF"}"
-    "-DBUILD_REMOTEGUI=${if client then "ON" else "OFF"}"
-    "-DBUILD_WEBSERVER=${if httpServer then "ON" else "OFF"}"
+    "-DBUILD_MONOLITHIC=${lib.boolToCMakeString monolithic}"
+    "-DBUILD_DAEMON=${lib.boolToCMakeString enableDaemon}"
+    "-DBUILD_REMOTEGUI=${lib.boolToCMakeString client}"
+    "-DBUILD_WEBSERVER=${lib.boolToCMakeString httpServer}"
   ];
 
   # aMule will try to `dlopen' libupnp and libixml, so help it
diff --git a/pkgs/tools/package-management/apt/default.nix b/pkgs/tools/package-management/apt/default.nix
index 352bf98a7068..0f40cf278497 100644
--- a/pkgs/tools/package-management/apt/default.nix
+++ b/pkgs/tools/package-management/apt/default.nix
@@ -72,8 +72,8 @@ stdenv.mkDerivation rec {
     "-DDOCBOOK_XSL=${docbook_xsl}/share/xml/docbook-xsl"
     "-DGNUTLS_INCLUDE_DIR=${gnutls.dev}/include"
     "-DROOT_GROUP=root"
-    "-DUSE_NLS=${if withNLS then "ON" else "OFF"}"
-    "-DWITH_DOC=${if withDocs then "ON" else "OFF"}"
+    "-DUSE_NLS=${lib.boolToCMakeString withNLS}"
+    "-DWITH_DOC=${lib.boolToCMakeString withDocs}"
   ];
 
   meta = with lib; {
diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
index 129f02e80172..c05a652ac8e2 100644
--- a/pkgs/tools/wayland/wl-mirror/default.nix
+++ b/pkgs/tools/wayland/wl-mirror/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DINSTALL_EXAMPLE_SCRIPTS=${if installExampleScripts then "ON" else "OFF"}"
+    "-DINSTALL_EXAMPLE_SCRIPTS=${lib.boolToCMakeString installExampleScripts}"
     "-DINSTALL_DOCUMENTATION=ON"
   ];
 
