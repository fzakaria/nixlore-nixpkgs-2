From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] qt6.qtbase: actually fix qmake. undo fe75dce135
Date: Sat, 16 Oct 2021 14:45:50 +0000
Message-ID: <141883.patch.32f841f1e23a@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/32f841f1e23a1bea042bdc9dbdbfcda26505ad3a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            | 18 ++++-
 .../qt-6/6.2/qtbase-qmake-use-env-vars.patch  | 27 -------
 .../libraries/qt-6/modules/qtbase.nix         | 72 +++++++++++++++++--
 3 files changed, 82 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 3fad6f7adf15..72ad85b85a7e 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -106,6 +106,12 @@ let
 
       mkDerivation = mkDerivationWith stdenvActual.mkDerivation;
 
+      # NOTE large packages:
+      # 150min qtdeclarative
+      # 90min qtbase
+      # 30min qtwayland
+      # qtquick3d?
+
       qtbase = callPackage ../modules/qtbase.nix {
         inherit (srcs.qtbase) src version;
         inherit bison cups harfbuzz libGL dconf gtk3 developerBuild decryptSslTraffic;
@@ -113,7 +119,6 @@ let
         inherit (darwin.apple_sdk.frameworks) AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
           CoreLocation CoreServices DiskArbitration Foundation OpenGL MetalKit IOKit;
         inherit (darwin) libobjc;
-        patches = [ ./qtbase-qmake-use-env-vars.patch ];
       };
 
       qt3d = callPackage ../modules/qt3d.nix {};
@@ -127,6 +132,17 @@ let
       qtmultimedia = callPackage ../modules/qtmultimedia.nix {
         inherit gstreamer gst-plugins-base;
       };
+
+      # experiment
+      qtbaseDistbuild = callPackage ../modules/qtbase.distbuild.nix {
+        inherit (srcs.qtbase) src version;
+        inherit bison cups harfbuzz libGL dconf gtk3 developerBuild decryptSslTraffic;
+        withGtk3 = true;
+        inherit (darwin.apple_sdk.frameworks) AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
+          CoreLocation CoreServices DiskArbitration Foundation OpenGL MetalKit IOKit;
+        inherit (darwin) libobjc;
+      };
+
       qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
       qtserialbus = callPackage ../modules/qtserialbus.nix {};
diff --git a/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch b/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch
deleted file mode 100644
index 01e8dc0af790..000000000000
--- a/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-# allow to set qmake variables via environment variables
-# for example QT_INSTALL_HEADERS
-#
-diff --git a/qmake/property.cpp b/qmake/property.cpp
-index 2a1c4170..9f88aeae 100644
---- a/qmake/property.cpp
-+++ b/qmake/property.cpp
-@@ -82,6 +82,19 @@ void QMakeProperty::reload()
-     QMakeLibraryInfo::reload();
-     for (unsigned i = 0; i < sizeof(propList)/sizeof(propList[0]); i++) {
-         QString name = QString::fromLatin1(propList[i].name);
-+
-+        QString env_val = qgetenv(propList[i].name);
-+        if (env_val.length() > 0) {
-+            // use value from environment variable
-+            //std::cout << "qmake/property.cpp env_val[" << qPrintable(name) << "] = " << qPrintable(env_val) << "\n";
-+            m_values[ProKey(name)] = env_val;
-+            m_values[ProKey(name + "/src")] = env_val;
-+            m_values[ProKey(name + "/get")] = env_val;
-+            m_values[ProKey(name + "/dev")] = env_val;
-+            m_values[ProKey(name + "/raw")] = env_val;
-+            continue;
-+        }
-+
-         if (!propList[i].singular) {
-             m_values[ProKey(name + "/src")] = QMakeLibraryInfo::rawLocation(
-                     propList[i].loc, QMakeLibraryInfo::EffectiveSourcePaths);
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 33a11075ced8..58b5ff797e35 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -5,11 +5,36 @@ copy config.summary to $out
 
 nix-shell -p cmake pkg-config dbus glib udev fontconfig freetype    libxkbcommon   libGL libdrm     libxml2 libxslt openssl sqlite sqlite.out sqlite.dev zlib harfbuzz icu libjpeg libpng pcre2 xlibsWrapper double-conversion util-linux
 
+FIXME
+DEBUG 1: /nix/store/i9vknhf60qi16k64h5zspmq6ysiijym4-qtbase-6.2.1-dev/mkspecs/common/linux.conf:22: QMAKE_INCDIR_OPENGL_ES2 := /nix/store/j1dn71biz3xfjkvjabk04fi1wpb11b7j-libGL-1.3.4-dev/include/nix/store/j1dn71biz3xfjkvjabk04fi1wpb11b7j-libGL-1.3.4-dev/include
+DEBUG 1: /nix/store/i9vknhf60qi16k64h5zspmq6ysiijym4-qtbase-6.2.1-dev/mkspecs/common/linux.conf:23: QMAKE_LIBDIR_OPENGL_ES2 := /nix/store/z6wgyqy9h6fhb80j54cfpfs27bg8py9q-libGL-1.3.4/lib/nix/store/z6wgyqy9h6fhb80j54cfpfs27bg8py9q-libGL-1.3.4/lib
+
+/nix/store/i9vknhf60qi16k64h5zspmq6ysiijym4-qtbase-6.2.1-dev/mkspecs/common/linux.conf
+QMAKE_INCDIR_OPENGL_ES2 = $$QMAKE_INCDIR_OPENGL/nix/store/j1dn71biz3xfjkvjabk04fi1wpb11b7j-libGL-1.3.4-dev/include
+QMAKE_LIBDIR_OPENGL_ES2 = $$QMAKE_LIBDIR_OPENGL/nix/store/z6wgyqy9h6fhb80j54cfpfs27bg8py9q-libGL-1.3.4/lib
+-> remove $$QMAKE_LIBDIR_OPENGL
+-> fix regex:
+      sed -i mkspecs/common/linux.conf \
+          -e "/^QMAKE_INCDIR_OPENGL/ s|$|${libGL.dev or libGL}/include|" \
+          -e "/^QMAKE_LIBDIR_OPENGL/ s|$|${libGL.out}/lib|"
+
+TODO qtconfig for qt4 -> qt5ct for qt5 -> qt6ct for qt6?
+
+TODO wrapQtAppsHook to set QT_PLUGIN_PATH
+https://nixos.wiki/wiki/Qt#qt.qpa.plugin:_Could_not_find_the_Qt_platform_plugin_.22xcb.22_in_.22.22
+https://github.com/NixOS/nixpkgs/blob/nixos-19.09/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L25
+https://github.com/NixOS/nixpkgs/issues/127277#issuecomment-865130858
+
+
+configure -headerdir $dev/include -> no effect, also not when setting -path $out
+-> try setting -path /, dirs must be subdirs of path?
+./cmake/QtProcessConfigureArgs.cmake
+  translate_path_input(headerdir INSTALL_INCLUDEDIR)
+
 */
 
 { stdenv, lib
 , src, patches ? [], version, qtCompatVersion
-, makeWrapper
 
 , coreutils, bison, flex, gdb, gperf, lndir, perl, pkg-config, python3
 , python3Packages # debug: split ninja build
@@ -61,8 +86,15 @@ nix-shell -p cmake pkg-config dbus glib udev fontconfig freetype    libxkbcommon
 , libGLSupported ? !stdenv.isDarwin
 , libGL
 # TODO libGL or libglvnd? libglvnd is "better"?
+
+/*
 , buildExamples ? false
 , buildTests ? false
+*/
+# debug TODO remove
+, buildExamples ? true
+, buildTests ? true
+
 , debug ? false
 , developerBuild ? false
 , decryptSslTraffic ? false
@@ -83,7 +115,13 @@ let
 
 qtbaseDrv = stdenv.mkDerivation rec {
   pname = "qtbase";
+
   inherit qtCompatVersion src version;
+  /*
+  inherit qtCompatVersion version;
+  src = /tmp/qtbase/qtbase-everywhere-src-6.2.1;
+  */
+
   debug = debugSymbols;
   # note: git repo: git://code.qt.io/qt/qtbase.git
 
@@ -150,7 +188,7 @@ qtbaseDrv = stdenv.mkDerivation rec {
     ] ++ lib.optional libGLSupported libGL
   );
 
-  buildInputs = [ python3 at-spi2-core makeWrapper ]
+  buildInputs = [ python3 at-spi2-core ]
     ++ lib.optionals (!stdenv.isDarwin)
     (
       [ libinput ]
@@ -322,9 +360,15 @@ qtbaseDrv = stdenv.mkDerivation rec {
     "-docdir" "$(out)/$(qtDocPrefix)"
     "-libdir" "$(out)/lib"
     "-bindir" "$(bin)/bin"
-    "-headerdir" "$(dev)/include"
+    "-headerdir" "$(dev)/include" # no effect?
     #"-hostdatadir $(dev)" # Data used by qmake. $(dev) or $(out)?
 
+    "-DQT6_INSTALL_HEADERS=$(dev)/include" # TODO verify
+    # build/lib/cmake/Qt6Core/Qt6CoreConfigExtras.cmake
+
+    "-DINSTALL_INCLUDEDIR=$(dev)/include" # TODO verify
+    # build/lib/cmake/Qt6BuildInternals/QtBuildInternalsExtra.cmake
+
     "-verbose"
     "-confirm-license"
     "-opensource"
@@ -616,9 +660,6 @@ qtbaseDrv = stdenv.mkDerivation rec {
       echo FIXME preInstall remove failed
     }
 
-    wrapProgram $dev/bin/qmake \
-      --set QT_INSTALL_HEADERS $dev/include
-
     echo postInstall done
   '';
 
@@ -719,7 +760,7 @@ in
 
 if !splitBuildInstall then qtbaseDrv
 else (qtbaseDrv // stdenv.mkDerivation rec {
-  buildInputs = [ qtbaseDrv ];
+  buildInputs = [ qtbaseDrv ] ++ qtbaseDrv.buildInputs;
   nativeBuildInputs = qtbaseDrv.nativeBuildInputs;
   inherit (qtbaseDrv) preHook fix_qt_builtin_paths fix_qt_module_paths; # fixQtModulePaths fixQtBuiltinPaths moveQtDevTools
   inherit (qtbaseDrv) pname version outputs;
@@ -862,6 +903,7 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
     #source env-vars # load env from buildPhase
   '' + qtbaseDrv.preInstall;
 
+  # FIXME this is not called -> add "runHook postInstall" to installPhase?
   postInstall = ''
     echo "splitBuildInstall install: postInstall"
   '' + qtbaseDrv.postInstall;
@@ -1047,6 +1089,17 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
     # .* = $$[QT_HOST_DATA/get] -> $dev
     sed -i -E 's,^(QMAKE_QT_CONFIG) = .*/(mkspecs/qconfig.pri)$,\1 = '$dev'/\2,' $dev/mkspecs/features/qt_config.prf
 
+    echo "writing $dev/bin/qt.conf"
+    cat >$dev/bin/qt.conf <<EOF
+    [Paths]
+    Prefix = $out
+    Binaries = $dev/bin
+    Headers = $dev/include
+    Plugins = $bin/$qtPluginPrefix
+    Qml2Imports = $bin/$qtQmlPrefix
+    Documentation = $dev/$qtDocPrefix
+    EOF
+
     echo "cached build: qtbaseDrv = ${qtbaseDrv}"
 
     echo "out = $out"
@@ -1054,3 +1107,8 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
     echo "dev = $dev"
   '';
 })
+
+/*
+TODO? in qtModules, patch QMAKE_QT_CONFIG
+*/
+
