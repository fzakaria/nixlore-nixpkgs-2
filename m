From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] qt6: nixpkgs-fmt
Date: Sat, 16 Oct 2021 14:46:08 +0000
Message-ID: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/a083ad8d3e7d37677f2ee0def77749a1ae395418
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            | 168 +++++----
 .../libraries/qt-6/mkDerivation.nix           |   2 +-
 .../libraries/qt-6/modules/qt5compat.nix      |   2 +-
 .../libraries/qt-6/modules/qtbase.nix         | 171 ++++++---
 .../libraries/qt-6/modules/qtlocation.nix     |   8 +-
 .../qt-6/modules/qtvirtualkeyboard.nix        |  22 +-
 .../libraries/qt-6/modules/qtwebengine.nix    | 181 +++++++---
 .../libraries/qt-6/modules/qtwebkit.nix       |  65 +++-
 .../libraries/qt-6/modules/qtwebview.nix      |  12 +-
 .../libraries/qt-6/qmake2cmake.nix            |   4 +-
 pkgs/development/libraries/qt-6/qtModule.nix  | 325 +++++++++---------
 11 files changed, 590 insertions(+), 370 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 19b0868561f6..d610c9b21652 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -1,24 +1,41 @@
 /*
 
-# Updates
+  # Updates
 
-Before a major version update, make a copy of this directory. (We like to
-keep the old version around for a short time after major updates.) Add a
-top-level attribute to `top-level/all-packages.nix`.
+  Before a major version update, make a copy of this directory. (We like to
+  keep the old version around for a short time after major updates.) Add a
+  top-level attribute to `top-level/all-packages.nix`.
 
-1. Update the URL in `pkgs/development/libraries/qt-6/$VERSION/fetch.sh`.
-2. From the top of the Nixpkgs tree, run
-   `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-6/$VERSION`.
-3. Check that the new packages build correctly.
-4. Commit the changes and open a pull request.
+  1. Update the URL in `pkgs/development/libraries/qt-6/$VERSION/fetch.sh`.
+  2. From the top of the Nixpkgs tree, run
+  `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-6/$VERSION`.
+  3. Check that the new packages build correctly.
+  4. Commit the changes and open a pull request.
 
 */
 
 { newScope
-, lib, stdenv, fetchurl, fetchgit, fetchpatch, fetchFromGitHub, makeSetupHook, makeWrapper
-, bison, cups, harfbuzz, libGL, perl, cmake, writeText
-, gstreamer, gst-plugins-base, gtk3, dconf
-, llvmPackages_5, darwin
+, lib
+, stdenv
+, fetchurl
+, fetchgit
+, fetchpatch
+, fetchFromGitHub
+, makeSetupHook
+, makeWrapper
+, bison
+, cups
+, harfbuzz
+, libGL
+, perl
+, cmake
+, writeText
+, gstreamer
+, gst-plugins-base
+, gtk3
+, dconf
+, llvmPackages_5
+, darwin
 
   # options
 , developerBuild ? false
@@ -39,11 +56,11 @@ let
     /* not-yet available for qt6
     qtwebkit = rec {
       src = fetchFromGitHub {
-        # https://github.com/qt/qtwebkit
-        owner = "qt";
-        repo = "qtwebkit";
-        rev = "v${version}";
-        sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
+      # https://github.com/qt/qtwebkit
+      owner = "qt";
+      repo = "qtwebkit";
+      rev = "v${version}";
+      sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
       };
       version = "5.212.0-alpha4";
     };
@@ -52,27 +69,28 @@ let
 
   qtModule =
     import ../qtModule.nix
-    {
-      inherit perl lib cmake writeText;
-      # Use a variant of mkDerivation that does not include wrapQtApplications
-      # to avoid cyclic dependencies between Qt modules.
-      mkDerivation =
-        import ../mkDerivation.nix
-        { inherit lib debug; wrapQtAppsHook = null; }
-        stdenvActual.mkDerivation;
-    }
-    { inherit self srcs; };
+      {
+        inherit perl lib cmake writeText;
+        # Use a variant of mkDerivation that does not include wrapQtApplications
+        # to avoid cyclic dependencies between Qt modules.
+        mkDerivation =
+          import ../mkDerivation.nix
+            { inherit lib debug; wrapQtAppsHook = null; }
+            stdenvActual.mkDerivation;
+      }
+      { inherit self srcs; };
 
   addPackages = self: with self;
     let
       callPackage = self.newScope { inherit qtCompatVersion qtModule srcs; };
-    in {
+    in
+    {
 
       inherit callPackage qtCompatVersion qtModule srcs;
 
       mkDerivationWith =
         import ../mkDerivation.nix
-        { inherit lib debug; inherit (self) wrapQtAppsHook; };
+          { inherit lib debug; inherit (self) wrapQtAppsHook; };
 
       mkDerivation = mkDerivationWith stdenvActual.mkDerivation;
 
@@ -91,13 +109,13 @@ let
         inherit (darwin) libobjc;
       };
 
-      qt3d = callPackage ../modules/qt3d.nix {};
-      qt5compat = callPackage ../modules/qt5compat.nix {};
-      qtcharts = callPackage ../modules/qtcharts.nix {};
-      qtconnectivity = callPackage ../modules/qtconnectivity.nix {};
-      qtdeclarative = callPackage ../modules/qtdeclarative.nix {};
-      qtdoc = callPackage ../modules/qtdoc.nix {};
-      qtimageformats = callPackage ../modules/qtimageformats.nix {};
+      qt3d = callPackage ../modules/qt3d.nix { };
+      qt5compat = callPackage ../modules/qt5compat.nix { };
+      qtcharts = callPackage ../modules/qtcharts.nix { };
+      qtconnectivity = callPackage ../modules/qtconnectivity.nix { };
+      qtdeclarative = callPackage ../modules/qtdeclarative.nix { };
+      qtdoc = callPackage ../modules/qtdoc.nix { };
+      qtimageformats = callPackage ../modules/qtimageformats.nix { };
       #qtlocation = callPackage ../modules/qtlocation.nix {};
       qtmultimedia = callPackage ../modules/qtmultimedia.nix {
         inherit gstreamer gst-plugins-base;
@@ -113,22 +131,22 @@ let
         inherit (darwin) libobjc;
       };
 
-      qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
-      qtpositioning = callPackage ../modules/qtpositioning.nix {};
-      qtsensors = callPackage ../modules/qtsensors.nix {};
-      qtserialbus = callPackage ../modules/qtserialbus.nix {};
-      qtserialport = callPackage ../modules/qtserialport.nix {};
-      qtshadertools = callPackage ../modules/qtshadertools.nix {};
-      qtquick3d = callPackage ../modules/qtquick3d.nix {};
-      qtquicktimeline = callPackage ../modules/qtquicktimeline.nix {};
-      qtsvg = callPackage ../modules/qtsvg.nix {};
-      qtscxml = callPackage ../modules/qtscxml.nix {};
-      qttools = callPackage ../modules/qttools.nix {};
-      qttranslations = callPackage ../modules/qttranslations.nix {};
+      qtnetworkauth = callPackage ../modules/qtnetworkauth.nix { };
+      qtpositioning = callPackage ../modules/qtpositioning.nix { };
+      qtsensors = callPackage ../modules/qtsensors.nix { };
+      qtserialbus = callPackage ../modules/qtserialbus.nix { };
+      qtserialport = callPackage ../modules/qtserialport.nix { };
+      qtshadertools = callPackage ../modules/qtshadertools.nix { };
+      qtquick3d = callPackage ../modules/qtquick3d.nix { };
+      qtquicktimeline = callPackage ../modules/qtquicktimeline.nix { };
+      qtsvg = callPackage ../modules/qtsvg.nix { };
+      qtscxml = callPackage ../modules/qtscxml.nix { };
+      qttools = callPackage ../modules/qttools.nix { };
+      qttranslations = callPackage ../modules/qttranslations.nix { };
       # FIXME cycle error
       # qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix {};
-      qtwayland = callPackage ../modules/qtwayland.nix {};
-      qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
+      qtwayland = callPackage ../modules/qtwayland.nix { };
+      qtwebchannel = callPackage ../modules/qtwebchannel.nix { };
       qtwebengine = callPackage ../modules/qtwebengine.nix {
         inherit (srcs.qtwebengine) version;
         inherit (darwin) cctools libobjc libunwind xnu;
@@ -142,42 +160,54 @@ let
         inherit (darwin.apple_sdk.frameworks) OpenGL;
       };
       */
-      qtwebsockets = callPackage ../modules/qtwebsockets.nix {};
+      qtwebsockets = callPackage ../modules/qtwebsockets.nix { };
       qtwebview = callPackage ../modules/qtwebview.nix {
         inherit (darwin.apple_sdk.frameworks) CoreFoundation WebKit;
       };
 
-      env = callPackage ../qt-env.nix {};
+      env = callPackage ../qt-env.nix { };
       full = env "qt-full-${qtbase.version}" ([
-        qt3d qtcharts qtconnectivity qtdeclarative qtdoc
+        qt3d
+        qtcharts
+        qtconnectivity
+        qtdeclarative
+        qtdoc
         qtimageformats
         # qtlocation
         qtmultimedia
-        qtsensors qtserialport qtsvg qttools qttranslations
+        qtsensors
+        qtserialport
+        qtsvg
+        qttools
+        qttranslations
         # FIXME cycle error
         # qtvirtualkeyboard
-        qtwebchannel qtwebengine
+        qtwebchannel
+        qtwebengine
         # qtwebkit
         qtwebsockets
         qtwebview
       ] ++ lib.optional (!stdenv.isDarwin) qtwayland);
 
-      qmake = makeSetupHook {
-        deps = [ self.qtbase.dev ];
-        substitutions = {
-          inherit debug;
-          fix_qmake_libtool = ../hooks/fix-qmake-libtool.sh;
-        };
-      } ../hooks/qmake-hook.sh;
+      qmake = makeSetupHook
+        {
+          deps = [ self.qtbase.dev ];
+          substitutions = {
+            inherit debug;
+            fix_qmake_libtool = ../hooks/fix-qmake-libtool.sh;
+          };
+        } ../hooks/qmake-hook.sh;
 
       qmake2cmake = callPackage ../qmake2cmake.nix { inherit srcs; };
 
-      wrapQtAppsHook = makeSetupHook {
-        deps = [ self.qtbase.dev makeWrapper ]
-          ++ lib.optional stdenv.isLinux self.qtwayland.dev;
-      } ../hooks/wrap-qt-apps-hook.sh;
+      wrapQtAppsHook = makeSetupHook
+        {
+          deps = [ self.qtbase.dev makeWrapper ]
+            ++ lib.optional stdenv.isLinux self.qtwayland.dev;
+        } ../hooks/wrap-qt-apps-hook.sh;
     };
 
-   self = lib.makeScope newScope addPackages;
+  self = lib.makeScope newScope addPackages;
 
-in self
+in
+self
diff --git a/pkgs/development/libraries/qt-6/mkDerivation.nix b/pkgs/development/libraries/qt-6/mkDerivation.nix
index 98f9a05fac7c..8f3af7289e58 100644
--- a/pkgs/development/libraries/qt-6/mkDerivation.nix
+++ b/pkgs/development/libraries/qt-6/mkDerivation.nix
@@ -9,7 +9,7 @@ args:
 let
   args_ = {
 
-    nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ wrapQtAppsHook ];
+    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ wrapQtAppsHook ];
 
   };
 in
diff --git a/pkgs/development/libraries/qt-6/modules/qt5compat.nix b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
index 111306912e5b..926e7d36d7a1 100644
--- a/pkgs/development/libraries/qt-6/modules/qt5compat.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
@@ -2,7 +2,7 @@
 , qtbase
 , qtdeclarative
 , libiconv
-# FIXME Configure summary: qt5compat is not using libiconv. bug in qt6?
+  # FIXME Configure summary: qt5compat is not using libiconv. bug in qt6?
 , icu
 , openssl
 }:
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index a4476ef72592..9b312a03228c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , src
-, patches ? []
+, patches ? [ ]
 , version
 , qtCompatVersion
 , coreutils
@@ -24,8 +24,8 @@
 , zstd
 , double-conversion
 , util-linux
-# FIXME checking Nixpkgs on aarch64-darwin: called without required argument 'utillinux'
-#, journalctl
+  # FIXME checking Nixpkgs on aarch64-darwin: called without required argument 'utillinux'
+  #, journalctl
 , systemd
 , libb2
 , md4c
@@ -42,26 +42,70 @@
 , epoxy
 
   # darwin support
-, libiconv, libobjc, xcbuild, AGL, AppKit, ApplicationServices, Carbon, Cocoa, CoreAudio, CoreBluetooth
-, CoreLocation, CoreServices, DiskArbitration, Foundation, OpenGL, MetalKit, IOKit
-
-, dbus, fontconfig, freetype, glib, harfbuzz, icu, libX11, libXcomposite
-, libXcursor, libXext, libXi, libXrender, libinput, libjpeg, libpng
-, libxcb, libxkbcommon, libxml2, libxslt, openssl
+, libiconv
+, libobjc
+, xcbuild
+, AGL
+, AppKit
+, ApplicationServices
+, Carbon
+, Cocoa
+, CoreAudio
+, CoreBluetooth
+, CoreLocation
+, CoreServices
+, DiskArbitration
+, Foundation
+, OpenGL
+, MetalKit
+, IOKit
+
+, dbus
+, fontconfig
+, freetype
+, glib
+, harfbuzz
+, icu
+, libX11
+, libXcomposite
+, libXcursor
+, libXext
+, libXi
+, libXrender
+, libinput
+, libjpeg
+, libpng
+, libxcb
+, libxkbcommon
+, libxml2
+, libxslt
+, openssl
 , pcre
-, pcre2, sqlite, udev
-, xcbutil, xcbutilimage, xcbutilkeysyms, xcbutilrenderutil, xcbutilwm
-, zlib, at-spi2-core
-, unixODBC , unixODBCDrivers
+, pcre2
+, sqlite
+, udev
+, xcbutil
+, xcbutilimage
+, xcbutilkeysyms
+, xcbutilrenderutil
+, xcbutilwm
+, zlib
+, at-spi2-core
+, unixODBC
+, unixODBCDrivers
 
   # optional dependencies
-, cups, libmysqlclient, postgresql
-, withGtk3 ? false, dconf, gtk3
+, cups
+, libmysqlclient
+, postgresql
+, withGtk3 ? false
+, dconf
+, gtk3
 
   # options
 , libGLSupported ? !stdenv.isDarwin
 , libGL
-# TODO libGL or libglvnd? libglvnd is "better"?
+  # TODO libGL or libglvnd? libglvnd is "better"?
 
 , buildExamples ? false
 , buildTests ? false
@@ -111,18 +155,23 @@ stdenv.mkDerivation rec {
     libxml2
     libxslt
     openssl
-    sqlite sqlite.out sqlite.dev
+    sqlite
+    sqlite.out
+    sqlite.dev
     zlib
     unixODBC
 
     # Text rendering
-    harfbuzz icu
+    harfbuzz
+    icu
 
     # Image formats
-    libjpeg libpng
+    libjpeg
+    libpng
     pcre2
     pcre # for glib-2.0
-    libproxy libproxy.dev # pulls kerberos
+    libproxy
+    libproxy.dev # pulls kerberos
     xlibsWrapper
     xlibs.libXdmcp
     xlibs.libXtst
@@ -158,18 +207,44 @@ stdenv.mkDerivation rec {
   ]) ++ (
     if stdenv.isDarwin then [
       # TODO: move to buildInputs, this should not be propagated.
-      AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
-      CoreLocation CoreServices DiskArbitration Foundation OpenGL
-      libobjc libiconv MetalKit IOKit
+      AGL
+      AppKit
+      ApplicationServices
+      Carbon
+      Cocoa
+      CoreAudio
+      CoreBluetooth
+      CoreLocation
+      CoreServices
+      DiskArbitration
+      Foundation
+      OpenGL
+      libobjc
+      libiconv
+      MetalKit
+      IOKit
     ] else [
-      dbus glib udev
+      dbus
+      glib
+      udev
 
       # Text rendering
-      fontconfig freetype
+      fontconfig
+      freetype
 
       # X11 libs
-      libX11 libXcomposite libXext libXi libXrender libxcb libxkbcommon xcbutil
-      xcbutilimage xcbutilkeysyms xcbutilrenderutil xcbutilwm
+      libX11
+      libXcomposite
+      libXext
+      libXi
+      libXrender
+      libxcb
+      libxkbcommon
+      xcbutil
+      xcbutilimage
+      xcbutilkeysyms
+      xcbutilrenderutil
+      xcbutilwm
     ] ++ lib.optional libGLSupported libGL
   );
 
@@ -177,7 +252,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (!stdenv.isDarwin)
     (
       [ libinput ]
-      ++ lib.optional withGtk3 gtk3
+        ++ lib.optional withGtk3 gtk3
     )
     ++ lib.optional developerBuild gdb
     ++ lib.optional (cups != null) cups
@@ -232,18 +307,18 @@ stdenv.mkDerivation rec {
     fi
   '' + (
     if stdenv.isDarwin then ''
-        # TODO this is a noop. these search patterns are not in configure
-        if false; then
-        sed -i \
-            -e 's|/usr/bin/xcode-select|xcode-select|' \
-            -e 's|/usr/bin/xcrun|xcrun|' \
-            -e 's|/usr/bin/xcodebuild|xcodebuild|' \
-            -e 's|QMAKE_CONF_COMPILER=`getXQMakeConf QMAKE_CXX`|QMAKE_CXX="clang++"\nQMAKE_CONF_COMPILER="clang++"|' \
-            ./configure
-        fi
-        substituteInPlace ./mkspecs/common/mac.conf \
-            --replace "/System/Library/Frameworks/OpenGL.framework/" "${OpenGL}/Library/Frameworks/OpenGL.framework/" \
-            --replace "/System/Library/Frameworks/AGL.framework/" "${AGL}/Library/Frameworks/AGL.framework/"
+      # TODO this is a noop. these search patterns are not in configure
+      if false; then
+      sed -i \
+          -e 's|/usr/bin/xcode-select|xcode-select|' \
+          -e 's|/usr/bin/xcrun|xcrun|' \
+          -e 's|/usr/bin/xcodebuild|xcodebuild|' \
+          -e 's|QMAKE_CONF_COMPILER=`getXQMakeConf QMAKE_CXX`|QMAKE_CXX="clang++"\nQMAKE_CONF_COMPILER="clang++"|' \
+          ./configure
+      fi
+      substituteInPlace ./mkspecs/common/mac.conf \
+          --replace "/System/Library/Frameworks/OpenGL.framework/" "${OpenGL}/Library/Frameworks/OpenGL.framework/" \
+          --replace "/System/Library/Frameworks/AGL.framework/" "${AGL}/Library/Frameworks/AGL.framework/"
     '' else lib.optionalString libGLSupported ''
       sed -i mkspecs/common/linux.conf \
           -e "/^QMAKE_INCDIR_OPENGL/ s|$|${libGL.dev or libGL}/include|" \
@@ -309,11 +384,11 @@ stdenv.mkDerivation rec {
     ''-D${if compareVersion "5.11.0" >= 0 then "LIBRESOLV_SO" else "NIXPKGS_LIBRESOLV"}="${stdenv.cc.libc.out}/lib/libresolv"''
     ''-DNIXPKGS_LIBXCURSOR="${libXcursor.out}/lib/libXcursor"''
   ] ++ lib.optional libGLSupported ''-DNIXPKGS_MESA_GL="${libGL.out}/lib/libGL"''
-    ++ lib.optional stdenv.isLinux "-DUSE_X11"
-    ++ lib.optionals withGtk3 [
-      ''-DNIXPKGS_QGTK3_XDG_DATA_DIRS="${gtk3}/share/gsettings-schemas/${gtk3.name}"''
-      ''-DNIXPKGS_QGTK3_GIO_EXTRA_MODULES="${dconf.lib}/lib/gio/modules"''
-    ] ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
+  ++ lib.optional stdenv.isLinux "-DUSE_X11"
+  ++ lib.optionals withGtk3 [
+    ''-DNIXPKGS_QGTK3_XDG_DATA_DIRS="${gtk3}/share/gsettings-schemas/${gtk3.name}"''
+    ''-DNIXPKGS_QGTK3_GIO_EXTRA_MODULES="${dconf.lib}/lib/gio/modules"''
+  ] ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
 
   prefixKey = "-prefix ";
 
@@ -334,9 +409,9 @@ stdenv.mkDerivation rec {
     #"-make minimal-static-tests"
   ]
   # FIXME these have no effect. maybe we must set cmakeFlags?
-  ++ lib.optional buildExamples ["-make examples"] # TODO install where?
-  ++ lib.optional developerBuild ["-developer-build"]
-  ++ lib.optional debug ["-debug"]
+  ++ lib.optional buildExamples [ "-make examples" ] # TODO install where?
+  ++ lib.optional developerBuild [ "-developer-build" ]
+  ++ lib.optional debug [ "-debug" ]
   ;
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/qt-6/modules/qtlocation.nix b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
index 687571f18d29..c50e902888e9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
@@ -5,9 +5,9 @@ qtModule {
   qtInputs = [ qtbase qtmultimedia ];
   outputs = [ "bin" "out" "dev" ];
   qmakeFlags = lib.optional stdenv.isDarwin [
-     # boost uses std::auto_ptr which has been disabled in clang with libcxx
-     # This flag re-enables this feature
-     # https://libcxx.llvm.org/docs/UsingLibcxx.html#c-17-specific-configuration-macros
-     "QMAKE_CXXFLAGS+=-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR"
+    # boost uses std::auto_ptr which has been disabled in clang with libcxx
+    # This flag re-enables this feature
+    # https://libcxx.llvm.org/docs/UsingLibcxx.html#c-17-specific-configuration-macros
+    "QMAKE_CXXFLAGS+=-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR"
   ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 0bd64e0850a6..a6e3989d6f44 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -24,15 +24,17 @@ qtModule {
 
 
   # TODO debug cycle error
-  splitBuildInstall = let
-    # set vars for postFixup
-    patch-cmake-files-sh = ../patch-cmake-files.sh;
-    patch-cmake-files-regex-diff = ../patch-cmake-files.regex.diff;
-    self.qtbase.version = version;
-    pname = "qtvirtualkeyboard";
-    version = "6.2.2";
-    qtCompatVersion = version;
-  in {
+  splitBuildInstall =
+    let
+      # set vars for postFixup
+      patch-cmake-files-sh = ../patch-cmake-files.sh;
+      patch-cmake-files-regex-diff = ../patch-cmake-files.regex.diff;
+      self.qtbase.version = version;
+      pname = "qtvirtualkeyboard";
+      version = "6.2.2";
+      qtCompatVersion = version;
+    in
+    {
 
     # copy-paste from qtModule
     postFixup = ''
@@ -158,6 +160,6 @@ qtModule {
       # `/nix/store/g8rbk52z0qws3pcifmlbq81y5rnda78g-qtvirtualkeyboard-6.2.2-bin/lib/libQt6VirtualKeyboard.so.6'
     '';
 
-  };
+    };
 
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index d2c6aa24e9be..f82ece63022e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -1,24 +1,50 @@
 { qtModule
-, qtdeclarative, qtwebchannel
-, qtpositioning, qtwebsockets
-
-/* TODO(milahu)
-  -- The following OPTIONAL packages have not been found:
-  * Qt6QmlCompilerPlus
-  * Qt6Designer
-*/
-
-# ninja is hard requirement for buildPhase
-# https://bugreports.qt.io/browse/QTBUG-96897
-, bison, coreutils, flex, git, gperf, ninja, pkg-config, python2, which
-, nodejs, qtbase, perl
-
-, xorg, libXcursor, libXScrnSaver, libXrandr, libXtst
-, libxshmfence, libXi
+, qtdeclarative
+, qtwebchannel
+, qtpositioning
+, qtwebsockets
+, bison
+, coreutils
+, flex
+, git
+, gperf
+, ninja
+  # ninja is hard requirement for buildPhase
+  # https://bugreports.qt.io/browse/QTBUG-96897
+, pkg-config
+, python2
+, which
+, nodejs
+, qtbase
+, perl
+, xorg
+, libXcursor
+, libXScrnSaver
+, libXrandr
+, libXtst
+, libxshmfence
+, libXi
 , xlibs
-, fontconfig, freetype, harfbuzz, icu, dbus, libdrm
-, zlib, minizip, libjpeg, libpng, libtiff, libwebp, libopus
-, jsoncpp, protobuf, libvpx, srtp, snappy, nss, libevent
+, fontconfig
+, freetype
+, harfbuzz
+, icu
+, dbus
+, libdrm
+, zlib
+, minizip
+, libjpeg
+, libpng
+, libtiff
+, libwebp
+, libopus
+, jsoncpp
+, protobuf
+, libvpx
+, srtp
+, snappy
+, nss
+, libevent
 , openssl
 , alsa-lib
 , pulseaudio
@@ -28,14 +54,35 @@
 , pipewire
 , enableProprietaryCodecs ? true
 , gn
-# TODO(milahu) remove gn?
-# -- Could NOT find Gn: Found unsuitable version "1718 (fd3d768)", but required is exact version "6.2.2"
-, cctools, libobjc, libunwind, sandbox, xnu
-, ApplicationServices, AVFoundation, Foundation, ForceFeedback, GameController, AppKit
-, ImageCaptureCore, CoreBluetooth, IOBluetooth, CoreWLAN, Quartz, Cocoa, LocalAuthentication
-, cups, openbsm, runCommand, xcbuild, writeScriptBin
+  # TODO(milahu) remove gn?
+  # -- Could NOT find Gn: Found unsuitable version "1718 (fd3d768)", but required is exact version "6.2.2"
+, cctools
+, libobjc
+, libunwind
+, sandbox
+, xnu
+, ApplicationServices
+, AVFoundation
+, Foundation
+, ForceFeedback
+, GameController
+, AppKit
+, ImageCaptureCore
+, CoreBluetooth
+, IOBluetooth
+, CoreWLAN
+, Quartz
+, Cocoa
+, LocalAuthentication
+, cups
+, openbsm
+, runCommand
+, xcbuild
+, writeScriptBin
 , ffmpeg
-, lib, stdenv, fetchpatch
+, lib
+, stdenv
+, fetchpatch
 , version ? null
 , qtCompatVersion
 , glib
@@ -46,12 +93,24 @@
 , kerberos
 }:
 
+# TODO(milahu) add optional dependencies? Qt6QmlCompilerPlus Qt6Designer
+
 qtModule rec {
   pname = "qtwebengine";
   qtInputs = [ qtdeclarative qtwebchannel qtwebsockets qtpositioning ];
   nativeBuildInputs = [
     # requires python2
-    bison coreutils flex git gperf ninja pkg-config python2 which gn nodejs
+    bison
+    coreutils
+    flex
+    git
+    gperf
+    ninja
+    pkg-config
+    python2
+    which
+    gn
+    nodejs
   ] ++ lib.optional stdenv.isDarwin xcbuild;
   doCheck = true;
   outputs = [ "out" "bin" "dev" ];
@@ -106,21 +165,22 @@ qtModule rec {
     sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
       src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
   '' + lib.optionalString stdenv.isDarwin (
-  ''
-    substituteInPlace src/buildtools/config/mac_osx.pri \
-      --replace 'QMAKE_CLANG_DIR = "/usr"' 'QMAKE_CLANG_DIR = "${stdenv.cc}"'
-  ''
-   # Following is required to prevent a build error:
-   # ninja: error: '/nix/store/z8z04p0ph48w22rqzx7ql67gy8cyvidi-SDKs/MacOSX10.12.sdk/usr/include/mach/exc.defs', needed by 'gen/third_party/crashpad/crashpad/util/mach/excUser.c', missing and no known rule to make it
-  + ''
-    substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/BUILD.gn \
-      --replace '$sysroot/usr' "${xnu}"
-  # Apple has some secret stuff they don't share with OpenBSM
-  substituteInPlace src/3rdparty/chromium/base/mac/mach_port_rendezvous.cc \
-    --replace "audit_token_to_pid(request.trailer.msgh_audit)" "request.trailer.msgh_audit.val[5]"
-  substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/mach/mach_message.cc \
-    --replace "audit_token_to_pid(audit_trailer->msgh_audit)" "audit_trailer->msgh_audit.val[5]"
-  '');
+    ''
+      substituteInPlace src/buildtools/config/mac_osx.pri \
+        --replace 'QMAKE_CLANG_DIR = "/usr"' 'QMAKE_CLANG_DIR = "${stdenv.cc}"'
+    ''
+    # Following is required to prevent a build error:
+    # ninja: error: '/nix/store/z8z04p0ph48w22rqzx7ql67gy8cyvidi-SDKs/MacOSX10.12.sdk/usr/include/mach/exc.defs', needed by 'gen/third_party/crashpad/crashpad/util/mach/excUser.c', missing and no known rule to make it
+    + ''
+        substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/BUILD.gn \
+          --replace '$sysroot/usr' "${xnu}"
+      # Apple has some secret stuff they don't share with OpenBSM
+      substituteInPlace src/3rdparty/chromium/base/mac/mach_port_rendezvous.cc \
+        --replace "audit_token_to_pid(request.trailer.msgh_audit)" "request.trailer.msgh_audit.val[5]"
+      substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/mach/mach_message.cc \
+        --replace "audit_token_to_pid(audit_trailer->msgh_audit)" "audit_trailer->msgh_audit.val[5]"
+    ''
+  );
 
   NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
     # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
@@ -181,16 +241,21 @@ qtModule rec {
   propagatedBuildInputs = [
 
     # Image formats
-    libjpeg libpng libtiff libwebp
+    libjpeg
+    libpng
+    libtiff
+    libwebp
 
     # Video formats
-    srtp libvpx
+    srtp
+    libvpx
 
     # Audio formats
     libopus
 
     # Text rendering
-    harfbuzz icu
+    harfbuzz
+    icu
 
     openssl
     glib
@@ -205,22 +270,38 @@ qtModule rec {
     kerberos
 
   ] ++ lib.optionals (!stdenv.isDarwin) [
-    dbus zlib minizip snappy nss protobuf jsoncpp
+    dbus
+    zlib
+    minizip
+    snappy
+    nss
+    protobuf
+    jsoncpp
 
     # Audio formats
     alsa-lib
     pulseaudio
 
     # Text rendering
-    fontconfig freetype
+    fontconfig
+    freetype
 
     libcap
     pciutils
 
     # X11 libs
-    xorg.xrandr libXScrnSaver libXcursor libXrandr xorg.libpciaccess libXtst
-    xorg.libXcomposite xorg.libXdamage libdrm xorg.libxkbfile
-    libxshmfence libXi
+    xorg.xrandr
+    libXScrnSaver
+    libXcursor
+    libXrandr
+    xorg.libpciaccess
+    libXtst
+    xorg.libXcomposite
+    xorg.libXdamage
+    libdrm
+    xorg.libxkbfile
+    libxshmfence
+    libXi
     xlibs.libXext
 
     # Pipewire
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
index eb39fee8766e..6999818b80ab 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
@@ -1,11 +1,32 @@
-{ qtModule, stdenv, lib, fetchurl
-, qtbase, qtdeclarative
-#, qtlocation
-, qtmultimedia, qtsensors, qtwebchannel
-, fontconfig, libwebp, libxml2, libxslt
-, sqlite, systemd, glib, gst_all_1, cmake
-, bison, flex, gdb, gperf, perl, pkg-config, python2, ruby
-, ICU, OpenGL
+{ qtModule
+, stdenv
+, lib
+, fetchurl
+, qtbase
+, qtdeclarative
+  #, qtlocation
+, qtmultimedia
+, qtsensors
+, qtwebchannel
+, fontconfig
+, libwebp
+, libxml2
+, libxslt
+, sqlite
+, systemd
+, glib
+, gst_all_1
+, cmake
+, bison
+, flex
+, gdb
+, gperf
+, perl
+, pkg-config
+, python2
+, ruby
+, ICU
+, OpenGL
 }:
 
 let
@@ -26,24 +47,34 @@ let
 in
 qtModule {
   pname = "qtwebkit";
-  qtInputs = [ qtbase qtdeclarative
+  qtInputs = [
+    qtbase
+    qtdeclarative
     #qtlocation
-  qtsensors ]
-    ++ lib.optional (stdenv.isDarwin && lib.versionAtLeast qtbase.version "5.9.0") qtmultimedia
-    ++ lib.optional usingAnnulenWebkitFork qtwebchannel;
+    qtsensors
+  ]
+  ++ lib.optional (stdenv.isDarwin && lib.versionAtLeast qtbase.version "5.9.0") qtmultimedia
+  ++ lib.optional usingAnnulenWebkitFork qtwebchannel;
   buildInputs = [ fontconfig libwebp libxml2 libxslt sqlite glib gst_all_1.gstreamer gst_all_1.gst-plugins-base ]
     ++ lib.optionals stdenv.isDarwin [ ICU OpenGL ]
     ++ lib.optional usingAnnulenWebkitFork hyphen;
   nativeBuildInputs = [
-    bison flex gdb gperf perl pkg-config python2 ruby
+    bison
+    flex
+    gdb
+    gperf
+    perl
+    pkg-config
+    python2
+    ruby
   ] ++ lib.optional usingAnnulenWebkitFork cmake;
 
   cmakeFlags = lib.optionals usingAnnulenWebkitFork ([ "-DPORT=Qt" ]
     ++ lib.optionals stdenv.isDarwin [
-      "-DQt5Multimedia_DIR=${lib.getDev qtmultimedia}/lib/cmake/Qt5Multimedia"
-      "-DQt5MultimediaWidgets_DIR=${lib.getDev qtmultimedia}/lib/cmake/Qt5MultimediaWidgets"
-      "-DMACOS_FORCE_SYSTEM_XML_LIBRARIES=OFF"
-    ]);
+    "-DQt5Multimedia_DIR=${lib.getDev qtmultimedia}/lib/cmake/Qt5Multimedia"
+    "-DQt5MultimediaWidgets_DIR=${lib.getDev qtmultimedia}/lib/cmake/Qt5MultimediaWidgets"
+    "-DMACOS_FORCE_SYSTEM_XML_LIBRARIES=OFF"
+  ]);
 
   # QtWebKit overrides qmake's default_pre and default_post features,
   # so its custom qmake files must be found first at the front of QMAKEPATH.
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebview.nix b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
index 4cf7a1c96f85..b6811e3877ad 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebview.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
@@ -6,12 +6,12 @@
 , CoreFoundation
 , WebKit
 
-/*
-# FIXME these should be propagated by qtwebengine
-, qtwebchannel
-, qtwebsockets
-, qtpositioning
-*/
+  /*
+    # FIXME these should be propagated by qtwebengine
+    , qtwebchannel
+    , qtwebsockets
+    , qtpositioning
+  */
 }:
 
 qtModule {
diff --git a/pkgs/development/libraries/qt-6/qmake2cmake.nix b/pkgs/development/libraries/qt-6/qmake2cmake.nix
index dbb1e1e79920..0e3325ac6003 100644
--- a/pkgs/development/libraries/qt-6/qmake2cmake.nix
+++ b/pkgs/development/libraries/qt-6/qmake2cmake.nix
@@ -1,6 +1,6 @@
 /*
-sample use
-nixpkgs/pkgs/tools/misc/qarma-for-qt6/default.nix
+  sample use
+  nixpkgs/pkgs/tools/misc/qarma-for-qt6/default.nix
 */
 
 { lib
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 4e89fe03f5f4..8b6609782a78 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,11 +1,11 @@
 /*
-FIXME qimgv (etc) should not require $dev packages
-$bin paths are ok, they are needed for plugins
+  FIXME qimgv (etc) should not require $dev packages
+  $bin paths are ok, they are needed for plugins
 */
 
 { lib, mkDerivation, perl, cmake, writeText }:
 
-{ self, srcs, patches ? [] }:
+{ self, srcs, patches ? [ ] }:
 
 argsRaw:
 
@@ -27,167 +27,168 @@ let
 in
 
 let
-drv1 = mkDerivation (args // {
-
-  # when splitting, disable all phases after buildPhase
-  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
-  dontCheck = splitBuildInstallEnabled;
-  dontInstall = splitBuildInstallEnabled;
-  dontFixup = splitBuildInstallEnabled;
-  dontInstallCheck = splitBuildInstallEnabled;
-  dontDist = splitBuildInstallEnabled;
-  postPhases = if splitBuildInstallEnabled then "splitBuildInstallLoad splitBuildInstallExport" else "";
-
-  # TODO better? how to load "hooks" for mkDerivation?
-  splitBuildInstallLoad = ''
-    . ${./split-build-install.export.sh}
-  '';
-  # FIXME this is slow: splitBuildInstallExport: storing variables
-  # -> parallel regex + track modified files (splitBuildInstall.patchedFiles.txt)
-  # or faster to patch all files?
-
-  inherit pname version src;
-  patches = args.patches or patches.${pname} or [];
-
-  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl cmake ];
-  propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
-
-  outputs = args.outputs or [ "out" "dev" ];
-  setOutputFlags = args.setOutputFlags or false;
-
-  # FIXME only needed for qt6
-  # set attributes for qt-6/hooks/qmake-hook.sh
-  # TODO better. we do not want to set this for every libsForQt6.callPackage target
-  inherit (self.qtbase) qtDocPrefix qtQmlPrefix qtPluginPrefix;
-
-  preHook = ''
-    . ${./hooks/move-qt-dev-tools.sh}
-    . ${./hooks/fix-qt-builtin-paths.sh}
-  '';
-
-  # help cmake to find $dev/lib/cmake
-  setupHook = writeText "setup-hook.sh" ''
-    echo "setupHook of ${pname}: add to QT_ADDITIONAL_PACKAGES_PREFIX_PATH: $1"
-    export "QT_ADDITIONAL_PACKAGES_PREFIX_PATH=''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH:+''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH}:}$1"
-  '';
-
-  preConfigure = ''
-    ${args.preConfigure or ""}
-
-    fixQtBuiltinPaths . '*.pr?'
-  '';
-
-  dontWrapQtApps = args.dontWrapQtApps or true;
-
-  # https://stackoverflow.com/a/70875733/10440128
-
-  # TODO verify for qt6: patching of pkgconfig files
-  # TODO test before buildPhase if the module will produce plugins
-  # FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version}
-  postFixup = ''
-    if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
-        find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
-            sed -i "$pc" \
-                -e "/^prefix=/ c prefix=''${!outputLib}" \
-                -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
-                -e "/^includedir=/ c includedir=''${!outputDev}/include"
-        done
-    fi
-
-    if [ -d $dev/lib/cmake ]; then
-      echo "patching output paths in $dev/lib/cmake ..."
-      find $dev/lib/cmake -name '*.cmake' -print0 \
-        | xargs -0 ${patch-cmake-files-sh} \
-        qtCompatVersion=${qtCompatVersion} \
-        QT_MODULE_NAME=${lib.toUpper pname} \
-        NIX_OUT_PATH=$out \
-        NIX_DEV_PATH=$dev \
-        NIX_BIN_PATH=$bin \
-        REGEX_FILE=${patch-cmake-files-regex-diff} --
-      echo "patching output paths in $dev/lib/cmake done"
-    fi
-
-    if [ -d $out/bin ]; then
-      # assume that all $out/bin are devTools
-      echo "move $out/bin to $dev/bin"
-      mkdir $dev || true
-      mv $out/bin $dev/bin
-    fi
-
-    if [ -d $out/plugins ]; then
-      if [ -z "$bin" ]; then
-        echo 'FIXME qt module has plugins but no "bin" output'
+  drv1 = mkDerivation (args // {
+
+    # when splitting, disable all phases after buildPhase
+    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
+    dontCheck = splitBuildInstallEnabled;
+    dontInstall = splitBuildInstallEnabled;
+    dontFixup = splitBuildInstallEnabled;
+    dontInstallCheck = splitBuildInstallEnabled;
+    dontDist = splitBuildInstallEnabled;
+    postPhases = if splitBuildInstallEnabled then "splitBuildInstallLoad splitBuildInstallExport" else "";
+
+    # TODO better? how to load "hooks" for mkDerivation?
+    splitBuildInstallLoad = ''
+      . ${./split-build-install.export.sh}
+    '';
+    # FIXME this is slow: splitBuildInstallExport: storing variables
+    # -> parallel regex + track modified files (splitBuildInstall.patchedFiles.txt)
+    # or faster to patch all files?
+
+    inherit pname version src;
+    patches = args.patches or patches.${pname} or [ ];
+
+    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ perl cmake ];
+    propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or [ ]);
+
+    outputs = args.outputs or [ "out" "dev" ];
+    setOutputFlags = args.setOutputFlags or false;
+
+    # FIXME only needed for qt6
+    # set attributes for qt-6/hooks/qmake-hook.sh
+    # TODO better. we do not want to set this for every libsForQt6.callPackage target
+    inherit (self.qtbase) qtDocPrefix qtQmlPrefix qtPluginPrefix;
+
+    preHook = ''
+      . ${./hooks/move-qt-dev-tools.sh}
+      . ${./hooks/fix-qt-builtin-paths.sh}
+    '';
+
+    # help cmake to find $dev/lib/cmake
+    setupHook = writeText "setup-hook.sh" ''
+      echo "setupHook of ${pname}: add to QT_ADDITIONAL_PACKAGES_PREFIX_PATH: $1"
+      export "QT_ADDITIONAL_PACKAGES_PREFIX_PATH=''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH:+''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH}:}$1"
+    '';
+
+    preConfigure = ''
+      ${args.preConfigure or ""}
+
+      fixQtBuiltinPaths . '*.pr?'
+    '';
+
+    dontWrapQtApps = args.dontWrapQtApps or true;
+
+    # https://stackoverflow.com/a/70875733/10440128
+
+    # TODO verify for qt6: patching of pkgconfig files
+    # TODO test before buildPhase if the module will produce plugins
+    # FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version}
+    postFixup = ''
+      if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
+          find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
+              sed -i "$pc" \
+                  -e "/^prefix=/ c prefix=''${!outputLib}" \
+                  -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
+                  -e "/^includedir=/ c includedir=''${!outputDev}/include"
+          done
       fi
-      if false; then
-        # WORKAROUND cycle error
-        echo "symlinking plugins"${""/* FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version} */}
-        mkdir -p $bin/lib/qt-${self.qtbase.version}
-        ln -s -v $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
-      else
-        # TODO test: cycle error?
-        mkdir -p $bin/lib/qt-${self.qtbase.version}
-        echo "moving plugins to $bin"
-        mv $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
+
+      if [ -d $dev/lib/cmake ]; then
+        echo "patching output paths in $dev/lib/cmake ..."
+        find $dev/lib/cmake -name '*.cmake' -print0 \
+          | xargs -0 ${patch-cmake-files-sh} \
+          qtCompatVersion=${qtCompatVersion} \
+          QT_MODULE_NAME=${lib.toUpper pname} \
+          NIX_OUT_PATH=$out \
+          NIX_DEV_PATH=$dev \
+          NIX_BIN_PATH=$bin \
+          REGEX_FILE=${patch-cmake-files-regex-diff} --
+        echo "patching output paths in $dev/lib/cmake done"
+      fi
+
+      if [ -d $out/bin ]; then
+        # assume that all $out/bin are devTools
+        echo "move $out/bin to $dev/bin"
+        mkdir $dev || true
+        mv $out/bin $dev/bin
+      fi
+
+      if [ -d $out/plugins ]; then
+        if [ -z "$bin" ]; then
+          echo 'FIXME qt module has plugins but no "bin" output'
+        fi
+        if false; then
+          # WORKAROUND cycle error
+          echo "symlinking plugins"${""/* FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version} */}
+          mkdir -p $bin/lib/qt-${self.qtbase.version}
+          ln -s -v $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
+        else
+          # TODO test: cycle error?
+          mkdir -p $bin/lib/qt-${self.qtbase.version}
+          echo "moving plugins to $bin"
+          mv $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
+        fi
+      elif [ -n "$bin" ]; then
+        echo 'FIXME qt module has no plugins but "bin" output'
+        echo '  -> in qtModule for ${pname}-${version}, remove bin from outputs'
+      fi
+
+      ${args.postFixup or ""}
+
+      echo "verify that all _IMPORT_PREFIX are replaced ..."
+      matches="$(find $dev/lib/cmake -name '*.cmake' -print0 | xargs -0 grep -HnF _IMPORT_PREFIX || true)"
+      if [ -n "$matches" ]; then
+        echo "fatal: _IMPORT_PREFIX was not replaced in:"
+        echo "$matches"
+        exit 1
       fi
-    elif [ -n "$bin" ]; then
-      echo 'FIXME qt module has no plugins but "bin" output'
-      echo '  -> in qtModule for ${pname}-${version}, remove bin from outputs'
-    fi
-
-    ${args.postFixup or ""}
-
-    echo "verify that all _IMPORT_PREFIX are replaced ..."
-    matches="$(find $dev/lib/cmake -name '*.cmake' -print0 | xargs -0 grep -HnF _IMPORT_PREFIX || true)"
-    if [ -n "$matches" ]; then
-      echo "fatal: _IMPORT_PREFIX was not replaced in:"
-      echo "$matches"
-      exit 1
-    fi
-    echo "verify that all _IMPORT_PREFIX are replaced done"
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.qt.io/";
-    description = "A cross-platform application framework for C++";
-    license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
-    maintainers = with maintainers; [ qknight ttuegel periklis bkchr milahu ];
-    platforms = platforms.unix;
-  } // (args.meta or {});
-});
+      echo "verify that all _IMPORT_PREFIX are replaced done"
+    '';
+
+    meta = with lib; {
+      homepage = "https://www.qt.io/";
+      description = "A cross-platform application framework for C++";
+      license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
+      maintainers = with maintainers; [ qknight ttuegel periklis bkchr milahu ];
+      platforms = platforms.unix;
+    } // (args.meta or { });
+  });
 in
 
 if (!splitBuildInstallEnabled) then drv1
-else mkDerivation (drv1.drvAttrs // {
-  src = drv1.out;
-  prePhases = "splitBuildInstallLoad splitBuildInstallImport";
-  postPhases = "";
-
-  # TODO better? how to load "hooks" for mkDerivation?
-  # separate script for import, to avoid rebuilds
-  splitBuildInstallLoad = ''
-    . ${./split-build-install.import.sh}
-  '';
-
-  # when splitting, disable all phases before buildPhase
-  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
-  dontUnpack = true;
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  # enable all install phases
-  dontCheck = false;
-  dontInstall = false;
-  dontFixup = false;
-  dontInstallCheck = false;
-  dontDist = false;
-
-  # avoid rebuild
-  installPhase = ''
-    runHook preInstall
-    cd /build/$sourceRoot/build
-    cmake -P cmake_install.cmake
-    runHook postInstall
-  '';
-
-} // argsFull.splitBuildInstall)
+else
+  mkDerivation (drv1.drvAttrs // {
+    src = drv1.out;
+    prePhases = "splitBuildInstallLoad splitBuildInstallImport";
+    postPhases = "";
+
+    # TODO better? how to load "hooks" for mkDerivation?
+    # separate script for import, to avoid rebuilds
+    splitBuildInstallLoad = ''
+      . ${./split-build-install.import.sh}
+    '';
+
+    # when splitting, disable all phases before buildPhase
+    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
+    dontUnpack = true;
+    dontPatch = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    # enable all install phases
+    dontCheck = false;
+    dontInstall = false;
+    dontFixup = false;
+    dontInstallCheck = false;
+    dontDist = false;
+
+    # avoid rebuild
+    installPhase = ''
+      runHook preInstall
+      cd /build/$sourceRoot/build
+      cmake -P cmake_install.cmake
+      runHook postInstall
+    '';
+
+  } // argsFull.splitBuildInstall)
