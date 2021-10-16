From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] qt-6: lint nix
Date: Sat, 16 Oct 2021 14:44:38 +0000
Message-ID: <141883.patch.4d1db86138a5@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4d1db86138a5f766e99870baade37f4b2113a323
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../libraries/qt-6/6.2/default.nix            | 19 ++---
 pkgs/development/libraries/qt-6/6.2/fetch.sh  |  3 +-
 .../libraries/qt-6/modules/qtbase.nix         | 82 ++++---------------
 .../libraries/qt-6/modules/qtdeclarative.nix  |  2 +-
 .../libraries/qt-6/modules/qtgamepad.nix      |  1 -
 .../libraries/qt-6/modules/qtmultimedia.nix   |  5 +-
 .../libraries/qt-6/modules/qtwebengine.nix    | 22 ++---
 .../libraries/qt-6/modules/qtwebkit.nix       |  4 +-
 pkgs/development/libraries/qt-6/qtModule.nix  |  2 +-
 9 files changed, 36 insertions(+), 104 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index bf293c4391f4..69e9d4c33470 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -16,7 +16,7 @@ top-level attribute to `top-level/all-packages.nix`.
 
 { newScope
 , lib, stdenv, fetchurl, fetchgit, fetchpatch, fetchFromGitHub, makeSetupHook, makeWrapper
-, bison, cups ? null, harfbuzz, libGL, perl
+, bison, cups, harfbuzz, libGL, perl
 , gstreamer, gst-plugins-base, gtk3, dconf
 , llvmPackages_5, darwin
 
@@ -33,7 +33,7 @@ let
   stdenvActual = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
 
   mirror = "https://download.qt.io";
-  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
+  srcs = import ./srcs.nix { inherit fetchurl mirror; } // {
     # qtwebkit does not have an official release tarball on the qt mirror and is
     # mostly maintained by the community.
     qtwebkit = rec {
@@ -153,13 +153,12 @@ let
   qtModule =
     import ../qtModule.nix
     {
-      inherit perl;
-      inherit lib;
+      inherit perl lib;
       # Use a variant of mkDerivation that does not include wrapQtApplications
       # to avoid cyclic dependencies between Qt modules.
       mkDerivation =
         import ../mkDerivation.nix
-        { inherit lib; inherit debug; wrapQtAppsHook = null; }
+        { inherit lib debug; wrapQtAppsHook = null; }
         stdenvActual.mkDerivation;
     }
     { inherit self srcs patches; };
@@ -173,16 +172,15 @@ let
 
       mkDerivationWith =
         import ../mkDerivation.nix
-        { inherit lib; inherit debug; inherit (self) wrapQtAppsHook; };
+        { inherit lib debug; inherit (self) wrapQtAppsHook; };
 
       mkDerivation = mkDerivationWith stdenvActual.mkDerivation;
 
       qtbase = callPackage ../modules/qtbase.nix {
         inherit (srcs.qtbase) src version;
         patches = patches.qtbase;
-        inherit bison cups harfbuzz libGL;
-        withGtk3 = true; inherit dconf gtk3;
-        inherit developerBuild decryptSslTraffic;
+        inherit bison cups harfbuzz libGL dconf gtk3 developerBuild decryptSslTraffic;
+        withGtk3 = true;
         inherit (darwin.apple_sdk.frameworks) AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
           CoreLocation CoreServices DiskArbitration Foundation OpenGL MetalKit IOKit;
         inherit (darwin) libobjc;
@@ -202,7 +200,6 @@ let
         inherit gstreamer gst-plugins-base;
       };
       qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
-      qtquick1 = null;
       qtquickcontrols = callPackage ../modules/qtquickcontrols.nix {};
       qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
       qtscript = callPackage ../modules/qtscript.nix {};
@@ -244,7 +241,7 @@ let
         qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
         qtwebview qtx11extras qtxmlpatterns
       ] ++ lib.optional (!stdenv.isDarwin) qtwayland
-        ++ lib.optional (stdenv.isDarwin) qtmacextras);
+        ++ lib.optional stdenv.isDarwin qtmacextras);
 
       qmake = makeSetupHook {
         deps = [ self.qtbase.dev ];
diff --git a/pkgs/development/libraries/qt-6/6.2/fetch.sh b/pkgs/development/libraries/qt-6/6.2/fetch.sh
index af77ef810e2b..bcd7fdbe4de0 100644
--- a/pkgs/development/libraries/qt-6/6.2/fetch.sh
+++ b/pkgs/development/libraries/qt-6/6.2/fetch.sh
@@ -1,2 +1 @@
-WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.0/submodules/ \
-            -A '*.tar.xz' )
+WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.0/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index b605f133be29..e74c37fd9bb3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -17,8 +17,8 @@
 , zlib, at-spi2-core
 
   # optional dependencies
-, cups ? null, libmysqlclient ? null, postgresql ? null
-, withGtk3 ? false, dconf ? null, gtk3 ? null
+, cups, libmysqlclient, postgresql
+, withGtk3 ? false, dconf, gtk3
 
   # options
 , libGLSupported ? !stdenv.isDarwin
@@ -30,12 +30,9 @@
 , decryptSslTraffic ? false
 }:
 
-assert withGtk3 -> dconf != null;
-assert withGtk3 -> gtk3 != null;
-
 let
   compareVersion = v: builtins.compareVersions version v;
-  qmakeCacheName = if compareVersion "5.12.4" < 0 then ".qmake.cache" else ".qmake.stash";
+  qmakeCacheName = ".qmake.stash";
   debugSymbols = debug || developerBuild;
 in
 
@@ -52,7 +49,7 @@ stdenv.mkDerivation {
 
     # Image formats
     libjpeg libpng
-    (if compareVersion "5.9.0" < 0 then pcre16 else pcre2)
+    pcre2
   ] ++ (
     if stdenv.isDarwin then [
       # TODO: move to buildInputs, this should not be propagated.
@@ -104,10 +101,10 @@ stdenv.mkDerivation {
 
   postPatch = ''
     for prf in qml_plugin.prf qt_plugin.prf qt_docs.prf qml_module.prf create_cmake.prf; do
-        substituteInPlace "mkspecs/features/$prf" \
-            --subst-var qtPluginPrefix \
-            --subst-var qtQmlPrefix \
-            --subst-var qtDocPrefix
+      substituteInPlace "mkspecs/features/$prf" \
+        --subst-var qtPluginPrefix \
+        --subst-var qtQmlPrefix \
+        --subst-var qtDocPrefix
     done
 
     # grep /bin/ configure
@@ -157,14 +154,6 @@ stdenv.mkDerivation {
   setOutputFlags = false;
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/lib:$PWD/plugins/platforms''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
-    # TODO remove
-    if false; then
-      : # noop
-    ${lib.optionalString (compareVersion "5.9.0" < 0) ''
-    # We need to set LD to CXX or otherwise we get nasty compile errors
-    export LD=$CXX
-    ''}
-    fi
 
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QT_PLUGIN_PREFIX=\"$qtPluginPrefix\""
   '';
@@ -199,10 +188,9 @@ stdenv.mkDerivation {
   ] ++ lib.optional libGLSupported ''-DNIXPKGS_MESA_GL="${libGL.out}/lib/libGL"''
     ++ lib.optional stdenv.isLinux "-DUSE_X11"
     ++ lib.optionals withGtk3 [
-         ''-DNIXPKGS_QGTK3_XDG_DATA_DIRS="${gtk3}/share/gsettings-schemas/${gtk3.name}"''
-         ''-DNIXPKGS_QGTK3_GIO_EXTRA_MODULES="${dconf.lib}/lib/gio/modules"''
-       ]
-    ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
+      ''-DNIXPKGS_QGTK3_XDG_DATA_DIRS="${gtk3}/share/gsettings-schemas/${gtk3.name}"''
+      ''-DNIXPKGS_QGTK3_GIO_EXTRA_MODULES="${dconf.lib}/lib/gio/modules"''
+    ] ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
 
   prefixKey = "-prefix ";
 
@@ -237,17 +225,6 @@ stdenv.mkDerivation {
     "-I" "${icu.dev}/include"
     "-pch"
   ] ++ lib.optional debugSymbols "-debug"
-
-  # TODO remove?
-    ++ lib.optionals (compareVersion "5.11.0" < 0) [
-    "-qml-debug"
-  ]
-  # TODO remove?
-    ++ lib.optionals (compareVersion "5.9.0" < 0) [
-    "-c++11"
-    "-no-reduce-relocations"
-  ]
-
     ++ lib.optionals developerBuild [
     "-developer-build"
     "-no-warnings-are-errors"
@@ -255,8 +232,7 @@ stdenv.mkDerivation {
     "-no-sse2"
   ] else
 
-  # TODO remove?
-  lib.optionals (compareVersion "5.9.0" >= 0) [
+  [
     "-sse2"
     "${lib.optionalString (!stdenv.hostPlatform.sse3Support)   "-no"}-sse3"
     "${lib.optionalString (!stdenv.hostPlatform.ssse3Support)  "-no"}-ssse3"
@@ -264,8 +240,7 @@ stdenv.mkDerivation {
     "${lib.optionalString (!stdenv.hostPlatform.sse4_2Support) "-no"}-sse4.2"
     "${lib.optionalString (!stdenv.hostPlatform.avxSupport)    "-no"}-avx"
     "${lib.optionalString (!stdenv.hostPlatform.avx2Support)   "-no"}-avx2"
-    ]
-
+  ]
   ) ++ [
     "-no-mips_dsp"
     "-no-mips_dspr2"
@@ -291,26 +266,14 @@ stdenv.mkDerivation {
     "-make tools"
     ''-${lib.optionalString (!buildExamples) "no"}make examples''
     ''-${lib.optionalString (!buildTests) "no"}make tests''
-  ]
-
-    # TODO remove?
-      ++ lib.optional (compareVersion "5.15.0" < 0) "-v"
-
-      ++ (
+  ] ++ (
       if stdenv.isDarwin then [
       "-platform macx-clang"
       "-no-fontconfig"
       "-qt-freetype"
       "-qt-libpng"
       "-no-framework"
-    ] else
-
-    # TODO remove?
-    [
-      "-${lib.optionalString (compareVersion "5.9.0" < 0) "no-"}rpath"
-    ] ++ lib.optional (compareVersion "5.15.0" < 0) "-system-xcb"
-
-      ++ [
+    ] else [
       "-xcb"
       "-qpa xcb"
       "-L" "${libX11.out}/lib"
@@ -325,24 +288,13 @@ stdenv.mkDerivation {
       ''-${lib.optionalString (cups == null) "no-"}cups''
       "-dbus-linked"
       "-glib"
-    ]
-
-    # TODO remove?
-      ++ lib.optional (compareVersion "5.15.0" < 0) "-system-libjpeg"
-
-      ++ [
       "-system-libpng"
     ] ++ lib.optional withGtk3 "-gtk"
-      ++ lib.optional (compareVersion "5.9.0" >= 0) "-inotify"
-      ++ lib.optionals (compareVersion "5.10.0" >= 0) [
+      "-inotify"
       # Without these, Qt stops working on kernels < 3.17. See:
       # https://github.com/NixOS/nixpkgs/issues/38832
       "-no-feature-renameat2"
       "-no-feature-getentropy"
-    ] ++ lib.optionals (compareVersion "5.12.1" < 0) [
-      # use -xkbcommon and -xkbcommon-evdev for versions before 5.12.1
-      "-system-xkbcommon"
-      "-xkbcommon-evdev"
     ] ++ lib.optionals (cups != null) [
       "-L" "${cups.lib}/lib"
       "-I" "${cups.dev}/include"
@@ -394,7 +346,5 @@ stdenv.mkDerivation {
     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
     maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
     platforms = platforms.unix;
-    #broken = stdenv.isDarwin && (compareVersion "5.9.0" < 0);
   };
-
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index 89f2672c26dd..f19074e08a0c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -8,7 +8,7 @@ qtModule {
   preConfigure = ''
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QML2_IMPORT_PREFIX=\"$qtQmlPrefix\""
   '';
-  configureFlags = lib.optionals (lib.versionAtLeast qtbase.version "5.11.0") [ "-qml-debug" ];
+  configureFlags = [ "-qml-debug" ];
   devTools = [
     "bin/qml"
     "bin/qmlcachegen"
diff --git a/pkgs/development/libraries/qt-6/modules/qtgamepad.nix b/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
index 2e266060a341..2bc1d8d1ea87 100644
--- a/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
@@ -3,7 +3,6 @@
 qtModule {
   pname = "qtgamepad";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index baf5c30e73c4..d7204d724458 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -16,9 +16,8 @@ qtModule {
   qtInputs = [ qtbase qtdeclarative ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
-    ++ lib.optional (stdenv.isLinux) alsa-lib
-    ++ lib.optional (lib.versionAtLeast qtbase.version "5.14.0" && stdenv.isLinux) wayland;
+    ++ lib.optionals stdenv.isLinux [ alsa-lib wayland ]
   outputs = [ "bin" "dev" "out" ];
   qmakeFlags = [ "GST_VERSION=1.0" ];
-  NIX_LDFLAGS = lib.optionalString (stdenv.isDarwin) "-lobjc";
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lobjc";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 03247487749a..35dd350ca1bc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -19,7 +19,7 @@
 , ApplicationServices, AVFoundation, Foundation, ForceFeedback, GameController, AppKit
 , ImageCaptureCore, CoreBluetooth, IOBluetooth, CoreWLAN, Quartz, Cocoa, LocalAuthentication
 , cups, openbsm, runCommand, xcbuild, writeScriptBin
-, ffmpeg ? null
+, ffmpeg
 , lib, stdenv, fetchpatch
 , version ? null
 , qtCompatVersion
@@ -79,29 +79,21 @@ qtModule {
     sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
       src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
   '' + lib.optionalString stdenv.isDarwin (
-  (if (lib.versionAtLeast qtCompatVersion "5.14") then ''
+  ''
     substituteInPlace src/buildtools/config/mac_osx.pri \
       --replace 'QMAKE_CLANG_DIR = "/usr"' 'QMAKE_CLANG_DIR = "${stdenv.cc}"'
-  '' else ''
-    substituteInPlace src/core/config/mac_osx.pri \
-      --replace 'QMAKE_CLANG_DIR = "/usr"' 'QMAKE_CLANG_DIR = "${stdenv.cc}"'
-  '')
+  ''
    # Following is required to prevent a build error:
    # ninja: error: '/nix/store/z8z04p0ph48w22rqzx7ql67gy8cyvidi-SDKs/MacOSX10.12.sdk/usr/include/mach/exc.defs', needed by 'gen/third_party/crashpad/crashpad/util/mach/excUser.c', missing and no known rule to make it
   + ''
     substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/BUILD.gn \
       --replace '$sysroot/usr' "${xnu}"
-  ''
   # Apple has some secret stuff they don't share with OpenBSM
-  + (if (lib.versionAtLeast qtCompatVersion "5.14") then ''
   substituteInPlace src/3rdparty/chromium/base/mac/mach_port_rendezvous.cc \
     --replace "audit_token_to_pid(request.trailer.msgh_audit)" "request.trailer.msgh_audit.val[5]"
   substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/mach/mach_message.cc \
     --replace "audit_token_to_pid(audit_trailer->msgh_audit)" "audit_trailer->msgh_audit.val[5]"
-  '' else ''
-  substituteInPlace src/3rdparty/chromium/base/mac/mach_port_broker.mm \
-    --replace "audit_token_to_pid(msg.trailer.msgh_audit)" "msg.trailer.msgh_audit.val[5]"
-  ''));
+  '';
 
   NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
     # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
@@ -134,7 +126,7 @@ qtModule {
   '';
 
   qmakeFlags = [ "--" "-system-ffmpeg" ]
-    ++ lib.optional (stdenv.isLinux && (lib.versionAtLeast qtCompatVersion "5.15")) "-webengine-webrtc-pipewire"
+    ++ lib.optional stdenv.isLinux "-webengine-webrtc-pipewire"
     ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
 
   propagatedBuildInputs = [
@@ -168,7 +160,6 @@ qtModule {
     xorg.xrandr libXScrnSaver libXcursor libXrandr xorg.libpciaccess libXtst
     xorg.libXcomposite xorg.libXdamage libdrm xorg.libxkbfile
 
-  ] ++ lib.optionals (stdenv.isLinux && (lib.versionAtLeast qtCompatVersion "5.15")) [
     # Pipewire
     pipewire_0_2
   ]
@@ -226,9 +217,6 @@ qtModule {
     [Paths]
     Prefix = ..
     EOF
-  '' + lib.optionalString (lib.versions.majorMinor qtCompatVersion == "5.15") ''
-    # Fix for out-of-sync QtWebEngine and Qt releases (since 5.15.3)
-    sed 's/${lib.head (lib.splitString "-" version)} /${qtCompatVersion} /' -i "$out"/lib/cmake/*/*Config.cmake
   '';
 
   requiredSystemFeatures = [ "big-parallel" ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
index dc9f5ccb9eb2..14ec475e700f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
@@ -63,8 +63,8 @@ qtModule {
 
   # Hack to avoid TMPDIR in RPATHs.
   preFixup = ''
-    rm -rf "$(pwd)"
-    mkdir "$(pwd)"
+    rm -rf "$PWD"
+    mkdir "$PWD"
   '';
 
   meta = {
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 767cbc91142d..9f72bfa338b8 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -51,7 +51,7 @@ mkDerivation (args // {
   '';
 
   meta = {
-    homepage = "http://www.qt.io";
+    homepage = "https://www.qt.io/";
     description = "A cross-platform application framework for C++";
     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
     maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
