From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] qt6: fix all modules - TODO fixup
Date: Sat, 16 Oct 2021 14:46:05 +0000
Message-ID: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/387e092eb5f0b90d840c101dc56cef2faa69c24d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            |  24 ++-
 .../qt-6/hooks/qttools-setup-hook.sh          |   1 -
 .../libraries/qt-6/modules/qt3d.nix           |  14 +-
 .../libraries/qt-6/modules/qt5compat.nix      |  14 +-
 .../libraries/qt-6/modules/qtbase.nix         | 109 +++++-----
 .../libraries/qt-6/modules/qtcharts.nix       |   7 +-
 .../libraries/qt-6/modules/qtconnectivity.nix |  12 +-
 .../libraries/qt-6/modules/qtdeclarative.nix  | 190 +-----------------
 .../libraries/qt-6/modules/qtdoc.nix          |   4 +-
 .../libraries/qt-6/modules/qtimageformats.nix |   3 +-
 .../libraries/qt-6/modules/qtmultimedia.nix   |  18 +-
 .../libraries/qt-6/modules/qtpositioning.nix  |  27 +--
 .../libraries/qt-6/modules/qtquick3d.nix      |   5 +-
 .../qt-6/modules/qtquicktimeline.nix          |   4 +-
 .../libraries/qt-6/modules/qtsensors.nix      |  10 +-
 .../libraries/qt-6/modules/qtserialport.nix   |  11 +-
 .../libraries/qt-6/modules/qtshadertools.nix  |   6 -
 .../libraries/qt-6/modules/qtsvg.nix          |   3 +-
 .../libraries/qt-6/modules/qttools.nix        |  40 +---
 .../libraries/qt-6/modules/qttranslations.nix |   4 +-
 .../qt-6/modules/qtvirtualkeyboard.nix        | 161 ++++++++++++++-
 .../libraries/qt-6/modules/qtwayland.nix      |  26 +--
 .../libraries/qt-6/modules/qtwebchannel.nix   |  12 +-
 .../libraries/qt-6/modules/qtwebengine.nix    | 149 +++++---------
 .../libraries/qt-6/modules/qtwebkit.nix       |   9 +-
 .../libraries/qt-6/modules/qtwebsockets.nix   |  12 +-
 .../libraries/qt-6/modules/qtwebview.nix      |  23 ++-
 .../qt-6/patch-cmake-files.regex.diff         |  80 ++++++++
 .../libraries/qt-6/patch-cmake-files.sh       |  59 ++++++
 pkgs/development/libraries/qt-6/qt-env.nix    |  27 ++-
 pkgs/development/libraries/qt-6/qtModule.nix  | 132 ++++++------
 .../qt-6/split-build-install.export.sh        |  33 ++-
 .../qt-6/split-build-install.import.sh        |  26 +--
 pkgs/top-level/all-packages.nix               |   2 +-
 34 files changed, 638 insertions(+), 619 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/hooks/qttools-setup-hook.sh
 create mode 100644 pkgs/development/libraries/qt-6/patch-cmake-files.regex.diff
 create mode 100755 pkgs/development/libraries/qt-6/patch-cmake-files.sh

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index b5ed7bde4769..19b0868561f6 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -16,7 +16,7 @@ top-level attribute to `top-level/all-packages.nix`.
 
 { newScope
 , lib, stdenv, fetchurl, fetchgit, fetchpatch, fetchFromGitHub, makeSetupHook, makeWrapper
-, bison, cups, harfbuzz, libGL, perl, cmake
+, bison, cups, harfbuzz, libGL, perl, cmake, writeText
 , gstreamer, gst-plugins-base, gtk3, dconf
 , llvmPackages_5, darwin
 
@@ -36,8 +36,10 @@ let
   srcs = import ./srcs.nix { inherit fetchurl mirror; } // {
     # qtwebkit does not have an official release tarball on the qt mirror and is
     # mostly maintained by the community.
+    /* not-yet available for qt6
     qtwebkit = rec {
       src = fetchFromGitHub {
+        # https://github.com/qt/qtwebkit
         owner = "qt";
         repo = "qtwebkit";
         rev = "v${version}";
@@ -45,12 +47,13 @@ let
       };
       version = "5.212.0-alpha4";
     };
+    */
   };
 
   qtModule =
     import ../qtModule.nix
     {
-      inherit perl lib cmake;
+      inherit perl lib cmake writeText;
       # Use a variant of mkDerivation that does not include wrapQtApplications
       # to avoid cyclic dependencies between Qt modules.
       mkDerivation =
@@ -95,7 +98,7 @@ let
       qtdeclarative = callPackage ../modules/qtdeclarative.nix {};
       qtdoc = callPackage ../modules/qtdoc.nix {};
       qtimageformats = callPackage ../modules/qtimageformats.nix {};
-      qtlocation = callPackage ../modules/qtlocation.nix {};
+      #qtlocation = callPackage ../modules/qtlocation.nix {};
       qtmultimedia = callPackage ../modules/qtmultimedia.nix {
         inherit gstreamer gst-plugins-base;
       };
@@ -122,7 +125,8 @@ let
       qtscxml = callPackage ../modules/qtscxml.nix {};
       qttools = callPackage ../modules/qttools.nix {};
       qttranslations = callPackage ../modules/qttranslations.nix {};
-      qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix {};
+      # FIXME cycle error
+      # qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix {};
       qtwayland = callPackage ../modules/qtwayland.nix {};
       qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
       qtwebengine = callPackage ../modules/qtwebengine.nix {
@@ -132,10 +136,12 @@ let
         inherit (darwin.apple_sdk.frameworks) ApplicationServices AVFoundation Foundation ForceFeedback GameController AppKit
           ImageCaptureCore CoreBluetooth IOBluetooth CoreWLAN Quartz Cocoa LocalAuthentication;
       };
+      /*
       qtwebkit = callPackage ../modules/qtwebkit.nix {
         inherit (darwin) ICU;
         inherit (darwin.apple_sdk.frameworks) OpenGL;
       };
+      */
       qtwebsockets = callPackage ../modules/qtwebsockets.nix {};
       qtwebview = callPackage ../modules/qtwebview.nix {
         inherit (darwin.apple_sdk.frameworks) CoreFoundation WebKit;
@@ -144,9 +150,15 @@ let
       env = callPackage ../qt-env.nix {};
       full = env "qt-full-${qtbase.version}" ([
         qt3d qtcharts qtconnectivity qtdeclarative qtdoc
-        qtimageformats qtlocation qtmultimedia
+        qtimageformats
+        # qtlocation
+        qtmultimedia
         qtsensors qtserialport qtsvg qttools qttranslations
-        qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
+        # FIXME cycle error
+        # qtvirtualkeyboard
+        qtwebchannel qtwebengine
+        # qtwebkit
+        qtwebsockets
         qtwebview
       ] ++ lib.optional (!stdenv.isDarwin) qtwayland);
 
diff --git a/pkgs/development/libraries/qt-6/hooks/qttools-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qttools-setup-hook.sh
deleted file mode 100644
index c320a7974471..000000000000
--- a/pkgs/development/libraries/qt-6/hooks/qttools-setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-qmakeFlags+=( "QMAKE_LRELEASE=@dev@/bin/lrelease" )
diff --git a/pkgs/development/libraries/qt-6/modules/qt3d.nix b/pkgs/development/libraries/qt-6/modules/qt3d.nix
index 63a516476f27..b6848a16c9ab 100644
--- a/pkgs/development/libraries/qt-6/modules/qt3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt3d.nix
@@ -1,7 +1,17 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule
+, qtbase
+, qtdeclarative
+, qtmultimedia
+, assimp
+}:
 
 qtModule {
   pname = "qt3d";
-  qtInputs = [ qtbase qtdeclarative ];
+  qtInputs = [ qtbase qtdeclarative qtmultimedia ];
+  propagatedBuildInputs = [ assimp ]; # TODO buildInputs?
   outputs = [ "out" "dev" "bin" ];
+  cmakeFlags = [
+    "-DQT_FEATURE_qt3d_vulkan=ON"
+    #"-DQT_FEATURE_qt3d_simd_avx2=ON" # avx2 would be nice, but is not portable?
+  ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qt5compat.nix b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
index 07c31a5eda78..111306912e5b 100644
--- a/pkgs/development/libraries/qt-6/modules/qt5compat.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
@@ -1,7 +1,6 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
-, qtdeclarative # TODO verify
+, qtdeclarative
 , libiconv
 # FIXME Configure summary: qt5compat is not using libiconv. bug in qt6?
 , icu
@@ -11,5 +10,14 @@
 qtModule {
   pname = "qt5compat";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ libiconv icu openssl openssl.dev libglvnd libxkbcommon vulkan-headers ];
+  buildInputs = [ libiconv icu openssl openssl.dev ];
+
+  cmakeFlags = [
+    "-DQT_FEATURE_iconv=ON" # icu?
+    /*
+    "-DQT_FEATURE_big_codecs=ON"
+    "-DQT_FEATURE_codecs=ON" # icu?
+    "-DQT_FEATURE_textcodec=ON" # icu?
+    */
+  ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index af113d98de12..a4476ef72592 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -20,6 +20,7 @@
 , xmlstarlet
 , libproxy
 , xlibsWrapper
+, xlibs
 , zstd
 , double-conversion
 , util-linux
@@ -33,6 +34,7 @@
 , libselinux
 , libsepol
 , vulkan-headers
+, vulkan-loader
 , libthai
 , libdrm
 , libdatrie
@@ -74,6 +76,13 @@ let
   debugSymbols = debug || developerBuild;
 
   splitBuildInstallEnabled = false; # debug post-build phases
+  # use only when needed, to avoid rebuilds
+  split-build-install-import-sh = if splitBuildInstallEnabled then ../split-build-install.import.sh else "";
+  split-build-install-export-sh = if splitBuildInstallEnabled then ../split-build-install.export.sh else "";
+  # TODO micro optimize: use only one regex in split-build-install.import.sh -> https://stackoverflow.com/a/29606752/10440128
+
+  patch-cmake-files-sh = ../patch-cmake-files.sh;
+  patch-cmake-files-regex-diff = ../patch-cmake-files.regex.diff;
 
 drv1 =
 stdenv.mkDerivation rec {
@@ -89,11 +98,9 @@ stdenv.mkDerivation rec {
 
   # TODO better? how to load "hooks" for mkDerivation?
   splitBuildInstallLoad = ''
-    . ${../split-build-install.export.sh}
+    . ${split-build-install-export-sh}
   '';
 
-
-
   pname = "qtbase";
 
   inherit qtCompatVersion src version;
@@ -115,13 +122,16 @@ stdenv.mkDerivation rec {
     libjpeg libpng
     pcre2
     pcre # for glib-2.0
-    libproxy libproxy.dev
+    libproxy libproxy.dev # pulls kerberos
     xlibsWrapper
+    xlibs.libXdmcp
+    xlibs.libXtst
+    xlibs.xcbutilcursor
     zstd
     double-conversion
     util-linux # mount for gio-2.0
     #journalctl
-    systemd
+    systemd # pulls kerberos
     libb2
     md4c
     mtdev
@@ -133,12 +143,14 @@ stdenv.mkDerivation rec {
 
     # TODO enable vulkan/openvg only when openGL is available
     vulkan-headers
+    vulkan-loader
 
     libthai # for pango
     libdrm
     libdatrie # for libthai
     epoxy # for gdk-3.0
-    #valgrind # for libdrm (optional, bloat)
+    #valgrind # for libdrm. TODO add? or is it bloat?
+    #tslib # touchscreen
   ] ++ (with unixODBCDrivers; [
     psql
     sqlite
@@ -184,6 +196,7 @@ stdenv.mkDerivation rec {
 
   inherit patches;
 
+  # also used in setupHook
   fix_qt_builtin_paths = ../hooks/fix-qt-builtin-paths.sh;
   fix_qt_module_paths = ../hooks/fix-qt-module-paths.sh;
 
@@ -332,13 +345,16 @@ stdenv.mkDerivation rec {
     "-DQT_FEATURE_sctp=ON"
     "-DQT_FEATURE_libproxy=ON"
     "-DQT_FEATURE_system_sqlite=ON"
+    "-DQT_FEATURE_vulkan=ON"
+    #"-DQT_FEATURE_openssl_linked=ON" # TODO? "Qt directly linked to OpenSSL"
+    #"-DQT_FEATURE_ltcg=ON" # default off
   ];
 
   outputs = [ "out" "bin" "dev" ];
 
   postInstall = ''
-    mkdir $bin $dev
-    mv $out/plugins $bin/
+    mkdir -p $dev $(dirname $bin/${qtPluginPrefix})
+    mv $out/plugins $bin/${qtPluginPrefix}
     mv $out/mkspecs $out/bin $dev/
   '';
   # postFixup: ln -v -s $out/libexec $dev/
@@ -354,49 +370,16 @@ stdenv.mkDerivation rec {
 
     ln -v -s $out/libexec $dev/
 
-    echo "patching output paths in cmake files ..."
-    (
-    cd $dev/lib/cmake
-    moduleNAME="${lib.toUpper pname}"
-    outEscaped=$(echo $out | sed 's,/,\\/,g')
-    devEscaped=$(echo $dev | sed 's,/,\\/,g')
-    if [ -n "$bin" ]; then
-    binEscaped=$(echo $bin | sed 's,/,\\/,g') # optional plugins
-    else binEscaped=""; fi
-
-    # TODO build the perlRegex string with nix? avoid the bash escape hell
-    # or use: read -d "" perlRegex <<EOF ... EOF
-    s=""
-    s+="s/^# Compute the installation prefix relative to this file\."
-    s+="\n.*?set\(_IMPORT_PREFIX \"\"\)\nendif\(\)"
-    s+="/# NixOS was here"
-    s+="\nset(_''${moduleNAME}_NIX_OUT \"$outEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_DEV \"$devEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_BIN \"$binEscaped\")/s;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?include/\\\''${_''${moduleNAME}_NIX_DEV}\/include/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\\\''${_''${moduleNAME}_NIX_OUT}\/libexec/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?lib/\\\''${_''${moduleNAME}_NIX_OUT}\/lib/g;" # must come after libexec
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake ...
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
-    s+="s/set\(_IMPORT_PREFIX\)"
-    s+="/set(_''${moduleNAME}_NIX_OUT)"
-    s+="\nset(_''${moduleNAME}_NIX_DEV)"
-    s+="\nset(_''${moduleNAME}_NIX_BIN)/g;"
-    s+="s/\\\''${QtBase_SOURCE_DIR}\/libexec/\\\''${QtBase_BINARY_DIR}\/libexec/g;" # QtBase_SOURCE_DIR = qtbase/$dev
-
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBEXECDIR}/$outEscaped\/libexec/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_BINDIR}/$devEscaped\/bin/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_DOCDIR}/$outEscaped\/share\/doc/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBDIR}/$outEscaped\/lib/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_MKSPECSDIR}/$devEscaped\/mkspecs/g;"
-    s+="s/\\\''${CMAKE_CURRENT_LIST_DIR}\/\.\.\/mkspecs/$devEscaped\/mkspecs/g;"
-    s+="s/\\\''${CMAKE_CURRENT_BINARY_DIR}\/mkspecs/$devEscaped\/mkspecs/g;"
-
-    perlRegex="$s"
-    find . -name '*.cmake' -print0 | xargs -0 perl -00 -p -i -e "$perlRegex"
-    echo "patching output paths in cmake files done"
-    )
+    echo "patching output paths in $dev/lib/cmake ..."
+    find $dev/lib/cmake -name '*.cmake' -print0 \
+      | xargs -0 ${patch-cmake-files-sh} \
+      qtCompatVersion=${qtCompatVersion} \
+      QT_MODULE_NAME=${lib.toUpper pname} \
+      NIX_OUT_PATH=$out \
+      NIX_DEV_PATH=$dev \
+      NIX_BIN_PATH=$bin \
+      REGEX_FILE=${patch-cmake-files-regex-diff} --
+    echo "patching output paths in $dev/lib/cmake done"
 
     # TODO generate qt.conf from buildInputs -> qmake -qtconf /path/to/qt.conf
     # Qml2Imports is provided by qtdeclarative
@@ -421,17 +404,19 @@ stdenv.mkDerivation rec {
     Documentation = $out/${qtDocPrefix}
     ; Qml2Imports = (provided by qtdeclarative)
     EOF
-  '';
-  /*
-    echo "verify that all _IMPORT_PREFIX are replaced ..."
-    matches="$(find . -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
-    if [ -n "$matches" ]; then
-      echo "fatal: _IMPORT_PREFIX was not replaced in:"
-      echo "$matches"
-      exit 1
-    fi
+
+    echo "verify that all _IMPORT_PREFIX are replaced in $dev/lib/cmake"
+    (
+      cd $dev/lib/cmake
+      matches="$(find . -name '*.cmake' -print0 | xargs -0 grep -HnF _IMPORT_PREFIX || true)"
+      if [ -n "$matches" ]; then
+        echo "fatal: _IMPORT_PREFIX was not replaced in:"
+        echo "$matches"
+        exit 1
+      fi
+    )
     echo "verify that all _IMPORT_PREFIX are replaced done"
-  */
+  '';
 
   dontStrip = debugSymbols;
 
@@ -463,7 +448,7 @@ stdenv.mkDerivation (drv1.drvAttrs // {
   # TODO better? how to load "hooks" for mkDerivation?
   # separate script for import, to avoid rebuilds
   splitBuildInstallLoad = ''
-    . ${../split-build-install.import.sh}
+    . ${split-build-install-import-sh}
   '';
 
   # when splitting, disable all phases before buildPhase
diff --git a/pkgs/development/libraries/qt-6/modules/qtcharts.nix b/pkgs/development/libraries/qt-6/modules/qtcharts.nix
index f5d034bcc327..b6e728a98eb1 100644
--- a/pkgs/development/libraries/qt-6/modules/qtcharts.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtcharts.nix
@@ -1,7 +1,10 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule
+, qtbase
+, qtdeclarative
+}:
 
 qtModule {
   pname = "qtcharts";
   qtInputs = [ qtbase qtdeclarative ];
-  outputs = [ "out" "dev" "bin" ];
+  outputs = [ "out" "dev" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
index ae3aa25427c8..52fc82eed94d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
@@ -1,8 +1,16 @@
-{ qtModule, lib, stdenv, qtbase, qtdeclarative, bluez }:
+{ qtModule
+, lib
+, stdenv
+, qtbase
+, qtdeclarative
+, bluez
+, pkg-config
+}:
 
 qtModule {
   pname = "qtconnectivity";
   qtInputs = [ qtbase qtdeclarative ];
   buildInputs = lib.optional stdenv.isLinux bluez;
-  outputs = [ "out" "dev" "bin" ];
+  nativeBuildInputs = [ pkg-config ]; # find bluez
+  outputs = [ "out" "dev" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index be7f78418dde..22d0705dd685 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -1,203 +1,21 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
 , qtshadertools
 , openssl
 , python3
-
-, lib # splitBuildInstall
-
-#, openvg, openvg-headers
-# https://bugreports.qt.io/browse/QTBUG-98040
-
 }:
 
-# TODO? qtModule rec { ... }
-# -> in splitBuildInstall, can use pname, version
+# TODO? Qt6QmlCompilerPlus
 
 qtModule {
   pname = "qtdeclarative";
   qtInputs = [ qtbase qtshadertools ];
-  buildInputs = [ openssl openssl.dev python3 /* openvg.shivavg openvg-headers */ libglvnd libxkbcommon vulkan-headers ];
+  propagatedBuildInputs = [ openssl openssl.dev python3 ];
   outputs = [ "out" "dev" "bin" ];
   preConfigure = ''
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QML2_IMPORT_PREFIX=\"$qtQmlPrefix\""
   '';
-  configureFlags = [ "-qml-debug" ];
-  # TODO build/?
-  devTools = [
-    "bin/qml"
-    "bin/qmlcachegen"
-    "bin/qmleasing"
-    "bin/qmlimportscanner"
-    "bin/qmllint"
-    "bin/qmlmin"
-    "bin/qmlplugindump"
-    "bin/qmlprofiler"
-    "bin/qmlscene"
-    "bin/qmltestrunner"
+  cmakeFlags = [
+    "-DQT_FEATURE_quick_designer=ON"
   ];
-
-  # debug: install is failing
-  splitBuildInstall =
-  let
-    # workaround for splitBuildInstall
-    pname = "qtdeclarative";
-    version = "6.2.2";
-    self = { inherit qtbase; };
-    args = { postFixup = ""; };
-  in
-  {
-    # needed to disable rebuild
-    # TODO simpler way? cmake hooks trigger rebuild?
-    /*
-    installPhase = ''
-      cmake -P cmake_install.cmake
-    '';
-    */
-
-
-  # copy from nixpkgs/pkgs/development/libraries/qt-6/qtModule.nix
-  # TODO move back when working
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
-    # TODO refactor. same code in qtbase.nix and qtModule.nix
-    echo "patching output paths in cmake files ..."
-    (
-    cd $dev/lib/cmake
-    moduleNAME="${lib.toUpper pname}"
-    outEscaped=$(echo $out | sed 's,/,\\/,g')
-    devEscaped=$(echo $dev | sed 's,/,\\/,g')
-    if [ -n "$bin" ]; then
-    binEscaped=$(echo $bin | sed 's,/,\\/,g') # optional plugins
-    else binEscaped=""; fi
-
-    # TODO build the perlRegex string with nix? avoid the bash escape hell
-    # or use: read -d "" perlRegex <<EOF ... EOF
-    s=""
-    s+="s/^# Compute the installation prefix relative to this file\."
-    s+="\n.*?set\(_IMPORT_PREFIX \"\"\)\nendif\(\)"
-    s+="/# NixOS was here"
-    s+="\nset(_''${moduleNAME}_NIX_OUT \"$outEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_DEV \"$devEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_BIN \"$binEscaped\")/s;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?include/\\\''${_''${moduleNAME}_NIX_DEV}\/include/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\\\''${_''${moduleNAME}_NIX_OUT}\/libexec/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?lib/\\\''${_''${moduleNAME}_NIX_OUT}\/lib/g;" # must come after libexec
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
-
-    # FIXME bin should be in NIX_DEV output
-    # workaround for cycle error
-    #s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake, qmldom ...
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_OUT}\/bin/g;" # qmake, qmldom ...
-
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?qml/\\\''${_''${moduleNAME}_NIX_OUT}\/lib\/qt-${version}\/lib\/qml/g;"
-    s+="s/set\(_IMPORT_PREFIX\)"
-    s+="/set(_''${moduleNAME}_NIX_OUT)"
-    s+="\nset(_''${moduleNAME}_NIX_DEV)"
-    s+="\nset(_''${moduleNAME}_NIX_BIN)/g;"
-    s+="s/\\\''${QtBase_SOURCE_DIR}\/libexec/\\\''${QtBase_BINARY_DIR}\/libexec/g;" # QtBase_SOURCE_DIR = qtbase/$dev
-
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBEXECDIR}/$outEscaped\/libexec/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_BINDIR}/$devEscaped\/bin/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_DOCDIR}/$outEscaped\/share\/doc/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBDIR}/$outEscaped\/lib/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_MKSPECSDIR}/$devEscaped\/mkspecs/g;"
-
-    # lib/cmake/Qt6/QtBuild.cmake
-    s+="s/\\\''${CMAKE_CURRENT_LIST_DIR}\/\.\.\/mkspecs/$devEscaped\/mkspecs/g;"
-    # lib/cmake/Qt6/QtPriHelpers.cmake
-    s+="s/\\\''${CMAKE_CURRENT_BINARY_DIR}\/mkspecs/$devEscaped\/mkspecs/g;"
-
-    #s+="s/\\\''${QtBase_SOURCE_DIR}\/lib/\\\''${QtBase_BINARY_DIR}\/lib/g;" # TODO?
-    perlRegex="$s"
-
-    echo "debug: perlRegex = $perlRegex"
-    find . -name '*.cmake' -exec perl -00 -p -i -e "$perlRegex" '{}' \;
-    echo "rc of find = $?" # zero when perl returns nonzero?
-    # FIXME catch errors from perl: find -> xargs
-    echo "patching output paths in cmake files done"
-
-    echo "verify that all _IMPORT_PREFIX are replaced ..."
-    matches="$(find . -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
-    if [ -n "$matches" ]; then
-      echo "fatal: _IMPORT_PREFIX was not replaced in:"
-      echo "$matches"
-      exit 1
-    fi
-    echo "verify that all _IMPORT_PREFIX are replaced done"
-    )
-
-    moveQtDevTools
-
-    # wontfix? moving plugins from $out to $bin:
-    # error: cycle detected in the references of output 'bin' from output 'out'
-    # -> keep all qt plugins in $out? for consistency
-    mkdir $bin || true
-    if false; then
-      if [ -d $out/plugins ]; then
-        echo "found plugins in $out/plugins"
-        ( cd $out/plugins; find . )
-        if [ -z "$bin" ]; then
-          echo 'fatal error: qt module has plugins but no "bin" output'
-          echo 'listing plugins ...'
-          find $out/plugins
-          echo 'listing plugins done'
-          echo 'todo: in qtModule for ${pname}-${version}, set:'
-          echo '  outputs = [ "out" "dev" "bin" ];'
-          exit 1
-        fi
-        echo "moving plugins to $bin/lib/qt-${self.qtbase.version}/plugins"
-        mkdir -p $bin/lib/qt-${self.qtbase.version}
-        mv $out/plugins $bin/lib/qt-${self.qtbase.version}
-      elif [ -n "$bin" ]; then
-        echo 'FIXME warning: qt module has no plugins but "bin" output'
-        echo 'todo: in qtModule for ${pname}-${version}, remove:'
-        echo '  outputs = [ "out" "dev" "bin" ];'
-      fi
-    fi
-
-    ${args.postFixup or ""}
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    cd /build/$sourceRoot/build
-    cmake -P cmake_install.cmake
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    find $out/lib/cmake -name '*Targets.cmake' | while read f
-    do
-      echo "patching cmake file $f"
-      sed -i -E 's,INTERFACE_INCLUDE_DIRECTORIES,INTERFACE_LINK_DIRECTORIES "''${_QTDECLARATIVE_NIX_OUT}/lib" # NixOS was here\n  &,' "$f"
-    done
-  '';
-
-  # TODO build/?
-  devTools = [
-    "build/bin/qml"
-    "build/bin/qmlcachegen"
-    "build/bin/qmleasing"
-    "build/bin/qmlimportscanner"
-    "build/bin/qmllint"
-    "build/bin/qmlmin"
-    "build/bin/qmlplugindump"
-    "build/bin/qmlprofiler"
-    "build/bin/qmlscene"
-    "build/bin/qmltestrunner"
-  ];
-
-
-  };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
index 4ef4915000e5..cde9af30ab93 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdoc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
@@ -1,4 +1,6 @@
-{ qtModule, qtdeclarative }:
+{ qtModule
+, qtdeclarative
+}:
 
 qtModule {
   pname = "qtdoc";
diff --git a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
index 0e8786dcc6dd..abe1cda5403e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
@@ -1,6 +1,5 @@
 { qtModule
 , qtbase
-, libglvnd, vulkan-headers # TODO should be inherited from qtbase
 , libwebp
 , jasper
 , libmng
@@ -10,6 +9,6 @@
 qtModule {
   pname = "qtimageformats";
   qtInputs = [ qtbase ];
-  buildInputs = [ libwebp jasper libmng libtiff libglvnd vulkan-headers ];
+  buildInputs = [ libwebp jasper libmng libtiff ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index dfb683309582..e28cac3ccce2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -3,21 +3,31 @@
 , stdenv
 , qtbase
 , qtdeclarative
+, qtshadertools
+, qtsvg
 , pkg-config
 , alsa-lib
 , gstreamer
 , gst-plugins-base
 , libpulseaudio
-, wayland
+, wayland # wayland-client.h
+, libunwind
 }:
 
+# TODO optional dependencies?
+# libdw
+# gstreamer-photography-1.0
+# AVFoundation -> darwin platform
+# WMF = Windows Media Foundation -> windows platform
+# MMRenderer -> qnx platform
+
 qtModule {
   pname = "qtmultimedia";
-  qtInputs = [ qtbase qtdeclarative ];
+  qtInputs = [ qtbase qtdeclarative qtsvg qtshadertools ];
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
+  buildInputs = [ gstreamer gst-plugins-base libpulseaudio libunwind ]
     ++ lib.optionals stdenv.isLinux [ alsa-lib wayland ];
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "out" "dev" ];
   qmakeFlags = [ "GST_VERSION=1.0" ];
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lobjc";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
index df53de8eb817..41193bc51ab5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
@@ -8,31 +8,14 @@
 , openssl
 , qtserialport
 , qtdeclarative
-
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
 }:
 
+# TODO? optional dependency: gconf
+
 qtModule {
   pname = "qtpositioning";
-  qtInputs = [ qtbase qtserialport ];
-  #buildInputs = [ libwebp jasper libmng zlib libglvnd libxkbcommon vulkan-headers ];
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    # FIXME should be propagated by qtbase
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
-  ];
-  # FIXME qt6: set this automatically
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}:${qtserialport.dev}"
-  '';
   outputs = [ "out" "dev" "bin" ];
+  qtInputs = [ qtbase qtdeclarative qtserialport ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
 }
-
-/*
--- The following OPTIONAL packages have not been found:
-
- * Qt6QmlCompilerPlus
- * Gypsy
- * Gconf
-*/
diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index a4e3992e55b1..87fc96025864 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -1,13 +1,12 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
-, qtdeclarative # TODO verify
+, qtdeclarative
 , openssl
 }:
 
 qtModule {
   pname = "qtquick3d";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ openssl openssl.dev libglvnd libxkbcommon vulkan-headers ];
+  buildInputs = [ openssl openssl.dev ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
index 37132e5b4961..ad6656f3b996 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
@@ -1,12 +1,10 @@
 { qtModule
 , qtbase
-, libglvnd, vulkan-headers # TODO should be inherited from qtbase
-, qtdeclarative # TODO verify
+, qtdeclarative
 }:
 
 qtModule {
   pname = "qtquicktimeline";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ libglvnd libxkbcommon vulkan-headers ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtsensors.nix b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
index 3fbd032b968f..43264d60c883 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsensors.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
@@ -1,7 +1,13 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule
+, qtbase
+, qtdeclarative
+, qtsvg
+}:
+
+# TODO sensorfw https://github.com/sailfishos/sensorfw
 
 qtModule {
   pname = "qtsensors";
-  qtInputs = [ qtbase qtdeclarative ];
+  qtInputs = [ qtbase qtdeclarative qtsvg ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtserialport.nix b/pkgs/development/libraries/qt-6/modules/qtserialport.nix
index 83931c6f4e73..70617e74ed09 100644
--- a/pkgs/development/libraries/qt-6/modules/qtserialport.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtserialport.nix
@@ -4,20 +4,13 @@
 , qtbase
 , systemd
 , pkg-config
-
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
 }:
 
 qtModule {
   pname = "qtserialport";
   qtInputs = [ qtbase ];
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isLinux "-DNIXPKGS_LIBUDEV=\"${lib.getLib systemd}/lib/libudev\"";
-
   nativeBuildInputs = [ pkg-config ]; # find systemd = udev
+  propagatedBuildInputs = [ systemd ]; # TODO buildInputs?
 
-  buildInputs = [
-    systemd
-    # FIXME should be propagated by qtbase
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
-  ];
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isLinux "-DNIXPKGS_LIBUDEV=\"${lib.getLib systemd}/lib/libudev\"";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index 4543ae8b6819..556ca567a7dc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -1,15 +1,9 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
 }:
 
 qtModule {
   pname = "qtshadertools";
   qtInputs = [ qtbase ];
-  buildInputs = [ libglvnd libxkbcommon vulkan-headers ];
   outputs = [ "out" "dev" ];
-  # quickfix so cmake can find bin/qsb
-  postFixup = ''
-    ln -v -s $out/bin $dev/
-  '';
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
index 9f9e8ba9081e..832e67b4b29d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
@@ -1,6 +1,5 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
 , libwebp
 , jasper
 , libmng
@@ -11,7 +10,7 @@
 qtModule {
   pname = "qtsvg";
   qtInputs = [ qtbase ];
-  buildInputs = [ libwebp jasper libmng zlib libglvnd libxkbcommon vulkan-headers ];
+  buildInputs = [ libwebp jasper libmng zlib ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
index 27008f6714ed..1f6325982ced 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools.nix
@@ -1,42 +1,14 @@
-{ qtModule, stdenv, lib, qtbase, qtdeclarative }:
+{ qtModule
+, stdenv
+, lib
+, qtbase
+, qtdeclarative
+}:
 
 qtModule {
   pname = "qttools";
   qtInputs = [ qtbase qtdeclarative ];
   outputs = [ "out" "dev" "bin" ];
 
-  # fixQtBuiltinPaths overwrites a builtin path we should keep
-  postPatch = ''
-    sed -i "src/linguist/linguist.pro" \
-        -e '/^cmake_linguist_config_version_file.input =/ s|$$\[QT_HOST_DATA.*\]|${lib.getDev qtbase}|'
-    sed -i "src/qtattributionsscanner/qtattributionsscanner.pro" \
-        -e '/^cmake_qattributionsscanner_config_version_file.input =/ s|$$\[QT_HOST_DATA.*\]|${lib.getDev qtbase}|'
-  '';
-
-  devTools = [
-    "bin/qcollectiongenerator"
-    "bin/linguist"
-    "bin/assistant"
-    "bin/qdoc"
-    "bin/lconvert"
-    "bin/designer"
-    "bin/qtattributionsscanner"
-    "bin/lrelease"
-    "bin/lrelease-pro"
-    "bin/pixeltool"
-    "bin/lupdate"
-    "bin/lupdate-pro"
-    "bin/qtdiag"
-    "bin/qhelpgenerator"
-    "bin/qtplugininfo"
-    "bin/qthelpconverter"
-    "bin/lprodump"
-    "bin/qdistancefieldgenerator"
-  ] ++ lib.optionals stdenv.isDarwin [
-    "bin/macdeployqt"
-  ];
-
   NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin ''-DNIXPKGS_QMLIMPORTSCANNER="${qtdeclarative.dev}/bin/qmlimportscanner"'';
-
-  setupHook = ../hooks/qttools-setup-hook.sh;
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index f49a4eb9a85d..4795cd9e1bfe 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,4 +1,6 @@
-{ qtModule, qttools }:
+{ qtModule
+, qttools
+}:
 
 qtModule {
   pname = "qttranslations";
diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 77f1948dbf43..0bd64e0850a6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -1,6 +1,163 @@
-{ qtModule, qtbase, qtdeclarative, qtsvg, hunspell  }:
+{ qtModule
+, qtbase
+, qtdeclarative
+, qtsvg
+, hunspell
+, pkg-config # find hunspell
+
+, lib # debug
+}:
+
+# TODO optional dependencies?
+# CerenceHwrAlphabetic
+# CerenceHwrCjk
+# CerenceXt9
+# MyScript
 
 qtModule {
   pname = "qtvirtualkeyboard";
-  qtInputs = [ qtbase qtdeclarative qtsvg hunspell ];
+  qtInputs = [ qtbase qtdeclarative qtsvg ];
+  propagatedBuildInputs = [ hunspell ];
+  nativeBuildInputs = [ pkg-config ];
+  outputs = [ "out" "bin" ];
+
+
+
+  # TODO debug cycle error
+  splitBuildInstall = let
+    # set vars for postFixup
+    patch-cmake-files-sh = ../patch-cmake-files.sh;
+    patch-cmake-files-regex-diff = ../patch-cmake-files.regex.diff;
+    self.qtbase.version = version;
+    pname = "qtvirtualkeyboard";
+    version = "6.2.2";
+    qtCompatVersion = version;
+  in {
+
+    # copy-paste from qtModule
+    postFixup = ''
+      if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
+          find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
+              sed -i "$pc" \
+                  -e "/^prefix=/ c prefix=''${!outputLib}" \
+                  -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
+                  -e "/^includedir=/ c includedir=''${!outputDev}/include"
+          done
+      fi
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
+
+
+      echo TODO debug cycle error
+
+
+
+      echo "bin -> grep out -> ?"
+      find $bin -type f -print0 | xargs -0 grep -F $(basename $out | cut -c1-32)
+      # $bin/lib/qt-6.2.2/plugins/**/*.so: binary file matches -> ok
+
+      echo "out -> grep bin -> ?"
+      find $out -type f -print0 | xargs -0 grep -F $(basename $bin | cut -c1-32) || true
+      # no matches -> should be no cycle 0__o
+
+      echo "bin -> ldd -> ?"
+      find $bin -name '*.so' -exec ldd '{}' ';' | cut -d' ' -f3 | sort | uniq | grep qtvirtualkeyboard
+      # $out/lib/libQt6HunspellInputMethod.so.6
+      # $out/lib/libQt6VirtualKeyboard.so.6
+
+      echo "out -> ldd -> ?"
+      (
+        ldd $out/lib/libQt6HunspellInputMethod.so.6
+        ldd $out/lib/libQt6VirtualKeyboard.so.6
+      ) | cut -d' ' -f3 | sort | uniq | grep qtvirtualkeyboard
+      # $out/lib/libQt6VirtualKeyboard.so.*
+
+      echo "symlinks out -> ?"
+      find $out -type l -print0 | xargs -0 ls -l -d
+      # $out/lib/libQt6VirtualKeyboard.so.6
+
+      echo "symlinks bin -> ?"
+      find $bin -type l -print0 | xargs -0 ls -l -d
+      # nothing
+
+
+      if false; then
+        echo ls $bin; ls $bin
+        echo ls $out; ls $out
+        echo ls $out/lib; ls $out/lib
+        echo find $bin; find $bin
+        mkdir -v $out/bin-todo-cycle-error
+        echo "move $bin/* to $out/bin-todo-cycle-error/"
+        mv -v $bin/* $out/bin-todo-cycle-error/
+      fi
+
+      echo rpath in bin
+      patchelf --print-rpath $bin/lib/qt-6.2.2/plugins/platforminputcontexts/libqtvirtualkeyboardplugin.so | tr : '\n'
+      # -> has $out
+
+
+
+      echo WORKAROUND cycle error
+
+      #mv -v $bin/lib/qt-${self.qtbase.version} $out/lib/
+      #ln -v -s $out/lib/qt-${self.qtbase.version} $bin/lib/
+      # -> cycle error
+
+      cp $out/lib/libQt6HunspellInputMethod.so.6 $bin/lib/
+      cp $out/lib/libQt6VirtualKeyboard.so.6 $bin/lib/
+
+      # remove $out from rpath in $bin
+      find $bin -type f -name '*.so*' | while read f
+      do
+        a=$(patchelf --print-rpath "$f" | tr : '\n')
+        b=$(echo "$a" | grep -v "$out" | tr '\n' :)
+        patchelf --set-rpath "$b" "$f"
+      done
+      # building '/nix/store/v8i5q36a4ywrgfaa46amyklgria4yk63-qt-full-6.2.2.drv'...
+      # error: collision between
+      # `/nix/store/s7xbm0p7hcwj4jrbp7fidg0zhr6b9y13-qtvirtualkeyboard-6.2.2    /lib/libQt6VirtualKeyboard.so.6' and
+      # `/nix/store/g8rbk52z0qws3pcifmlbq81y5rnda78g-qtvirtualkeyboard-6.2.2-bin/lib/libQt6VirtualKeyboard.so.6'
+    '';
+
+  };
+
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index ce0831217370..87fdf6fe4ae2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,14 +1,5 @@
-/*
-FIXME
-The following OPTIONAL packages have not been found:
- * Qt6Quick
--> qtdeclarative?
-*/
-
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
-# TODO should be inherited from qtbase
 , qtquick3d
 , qtdeclarative
 , wayland
@@ -19,20 +10,7 @@ The following OPTIONAL packages have not been found:
 
 qtModule {
   pname = "qtwayland";
-  qtInputs = [
-    qtbase
-    #qtdeclarative # qtquick not here?
-  ];
-  buildInputs = [ wayland pkg-config xlibsWrapper libdrm
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite ];
+  qtInputs = [ qtbase qtdeclarative ];
+  buildInputs = [ wayland pkg-config xlibsWrapper libdrm ];
   outputs = [ "out" "dev" "bin" ];
-/*
-  # FIXME qtdeclarative cmake files?
-  # add LINK_DIRECTORIES to
-  # /nix/store/ifp0qbw57pxqsddpmpvnw2wgyxhcbmsq-qtdeclarative-6.2.1-dev/lib/cmake/Qt6Quick/Qt6QuickTargets.cmake
-  # set_target_properties(Qt6::Quick PROPERTIES
-  preConfigure = ''
-    export LD_LIBRARY_PATH="${qtdeclarative}/lib:$LD_LIBRARY_PATH"
-  '';
-*/
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
index 873b0574e5d1..cb04cf7cf46b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
@@ -3,21 +3,11 @@
 , qtdeclarative
 , qtwebsockets
 , openssl
-
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
 }:
 
 qtModule {
   pname = "qtwebchannel";
   qtInputs = [ qtbase qtdeclarative qtwebsockets ];
-  buildInputs = [
-    openssl
-    # FIXME should be propagated by qtbase
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
-  ];
+  buildInputs = [ openssl ];
   outputs = [ "out" "dev" ];
-  # FIXME qt6: set this automatically
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}:${qtwebsockets.dev}"
-  '';
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 66474caef36b..d2c6aa24e9be 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -1,72 +1,21 @@
-# FIXME configureFlags are ignored
-
-/*
-
-Configure summary:
-
-WebEngine Repository Build Options:
-  Build Ninja ............................ no
-  Build Gn ............................... yes
-  Jumbo Build ............................ yes
-  Developer build ........................ no
-  Build QtWebEngine Modules:
-    Build QtWebEngineCore ................ yes
-    Build QtWebEngineWidgets ............. yes
-    Build QtWebEngineQuick ............... yes
-  Build QtPdf Modules:
-    Build QtPdfWidgets ................... no
-    Build QtPdfQuick ..................... no
-  Optional system libraries:
-    re2 .................................. yes
-    icu .................................. no
-    libwebp, libwebpmux and libwebpdemux . yes
-    opus ................................. yes
-    ffmpeg ............................... no
-    libvpx ............................... yes
-    snappy ............................... yes
-    glib ................................. yes
-    zlib ................................. yes
-    minizip .............................. yes
-    libevent ............................. no
-    libxml2 and libxslt .................. no
-    lcms2 ................................ yes
-    png .................................. yes
-    jpeg ................................. yes
-    harfbuzz ............................. yes
-    freetype ............................. yes
-    libpci ............................... yes
-Qt WebEngineCore:
-  Embedded build ......................... no
-  Full debug information ................. no
-  Sanitizer support ...................... no
-  Pepper Plugins ......................... yes
-  Printing and PDF ....................... yes
-  Proprietary Codecs ..................... no
-  Spellchecker ........................... yes
-  Native Spellchecker .................... no
-  WebRTC ................................. yes
-  PipeWire over GIO ...................... no
-  Geolocation ............................ yes
-  WebChannel support ..................... yes
-  Kerberos Authentication ................ no
-  Extensions ............................. yes
-  Support GLX on qpa-xcb ................. yes
-  Use ALSA ............................... yes
-  Use PulseAudio ......................... yes
-Qt WebEngineQuick:
-  UI Delegates ........................... yes
-
-*/
-
 { qtModule
 , qtdeclarative, qtwebchannel
 , qtpositioning, qtwebsockets
 
+/* TODO(milahu)
+  -- The following OPTIONAL packages have not been found:
+  * Qt6QmlCompilerPlus
+  * Qt6Designer
+*/
+
+# ninja is hard requirement for buildPhase
+# https://bugreports.qt.io/browse/QTBUG-96897
 , bison, coreutils, flex, git, gperf, ninja, pkg-config, python2, which
 , nodejs, qtbase, perl
 
 , xorg, libXcursor, libXScrnSaver, libXrandr, libXtst
 , libxshmfence, libXi
+, xlibs
 , fontconfig, freetype, harfbuzz, icu, dbus, libdrm
 , zlib, minizip, libjpeg, libpng, libtiff, libwebp, libopus
 , jsoncpp, protobuf, libvpx, srtp, snappy, nss, libevent
@@ -76,9 +25,11 @@ Qt WebEngineQuick:
 , libcap
 , pciutils
 , systemd
-, pipewire_0_2
+, pipewire
 , enableProprietaryCodecs ? true
 , gn
+# TODO(milahu) remove gn?
+# -- Could NOT find Gn: Found unsuitable version "1718 (fd3d768)", but required is exact version "6.2.2"
 , cctools, libobjc, libunwind, sandbox, xnu
 , ApplicationServices, AVFoundation, Foundation, ForceFeedback, GameController, AppKit
 , ImageCaptureCore, CoreBluetooth, IOBluetooth, CoreWLAN, Quartz, Cocoa, LocalAuthentication
@@ -92,43 +43,21 @@ Qt WebEngineQuick:
 , libxslt
 , lcms2
 , re2
-
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
+, kerberos
 }:
 
 qtModule rec {
   pname = "qtwebengine";
   qtInputs = [ qtdeclarative qtwebchannel qtwebsockets qtpositioning ];
   nativeBuildInputs = [
+    # requires python2
     bison coreutils flex git gperf ninja pkg-config python2 which gn nodejs
   ] ++ lib.optional stdenv.isDarwin xcbuild;
   doCheck = true;
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "out" "bin" "dev" ];
 
   enableParallelBuilding = true;
 
-  /* breaks with ninja
-  # debug: install is failing
-  # splitBuildInstall requires cmake, not ninja
-  splitBuildInstall =
-  let
-    # workaround for splitBuildInstall
-    pname = "qtwebengine";
-    version = "6.2.2";
-    self = { inherit qtbase; };
-    args = { postFixup = ""; };
-  in
-  {
-    # needed to disable rebuild
-    installPhase = ''
-      runHook preInstall
-      cd /build/$sourceRoot/build
-      cmake -P cmake_install.cmake
-      runHook postInstall
-    '';
-  };
-  */
-
   # Don’t use the gn setup hook
   dontUseGnConfigure = true;
 
@@ -136,6 +65,11 @@ qtModule rec {
   # which cannot be set at the same time as -Wformat-security
   hardeningDisable = [ "format" ];
 
+  # disable ninja line-clearing
+  preBuild = ''
+    export TERM=dumb
+  '';
+
   postPatch = ''
     # Patch Chromium build tools
     (
@@ -210,8 +144,8 @@ qtModule rec {
     "-fno-objc-arc"
   ];
 
+  # FIXME set in hook: QT_ADDITIONAL_PACKAGES_PREFIX_PATH
   preConfigure = ''
-    # FIXME qt6: set this automatically
     export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}:${qtwebsockets.dev}:${qtwebchannel.dev}:${qtpositioning.dev}"
 
     export NINJAFLAGS=-j$NIX_BUILD_CORES
@@ -221,11 +155,28 @@ qtModule rec {
     fi
   '';
 
-  # FIXME flags are ignored
-  configureFlags = [ "-system-ffmpeg" ]
-    ++ lib.optional stdenv.isLinux "-webengine-webrtc-pipewire"
-    ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
-  qmakeFlags = [ "--" ] ++ configureFlags;
+  cmakeFlags =
+    [
+      "-DQT_FEATURE_qtpdf_build=ON"
+      "-DQT_FEATURE_qtpdf_widgets_build=ON"
+      "-DQT_FEATURE_qtpdf_quick_build=ON"
+      "-DQT_FEATURE_pdf_v8=ON"
+      "-DQT_FEATURE_pdf_xfa=ON"
+      "-DQT_FEATURE_pdf_xfa_bmp=ON"
+      "-DQT_FEATURE_pdf_xfa_gif=ON"
+      "-DQT_FEATURE_pdf_xfa_png=ON"
+      "-DQT_FEATURE_pdf_xfa_tiff=ON"
+      "-DQT_FEATURE_webengine_system_icu=ON"
+      "-DQT_FEATURE_webengine_system_libevent=ON"
+      "-DQT_FEATURE_webengine_system_libxml=ON"
+      "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+      #"-DQT_FEATURE_webengine_native_spellchecker=ON" # android only. https://bugreports.qt.io/browse/QTBUG-100293
+      "-DQT_FEATURE_webengine_kerberos=ON" # auth -> requires include/gssapi.h -> kerberos
+      "-DQT_FEATURE_webengine_sanitizer=ON"
+    ]
+    ++ lib.optional stdenv.isLinux "-DQT_FEATURE_webengine_webrtc_pipewire=ON" # TODO(milahu) why linux only? (ported from qt5)
+    ++ lib.optional enableProprietaryCodecs "-DQT_FEATURE_webengine_proprietary_codecs=ON"
+  ;
 
   propagatedBuildInputs = [
 
@@ -251,8 +202,7 @@ qtModule rec {
     libevent
     ffmpeg
 
-    # FIXME should be propagated by qtbase
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
+    kerberos
 
   ] ++ lib.optionals (!stdenv.isDarwin) [
     dbus zlib minizip snappy nss protobuf jsoncpp
@@ -271,9 +221,10 @@ qtModule rec {
     xorg.xrandr libXScrnSaver libXcursor libXrandr xorg.libpciaccess libXtst
     xorg.libXcomposite xorg.libXdamage libdrm xorg.libxkbfile
     libxshmfence libXi
+    xlibs.libXext
 
     # Pipewire
-    pipewire_0_2
+    pipewire
   ]
 
   # FIXME These dependencies shouldn't be needed but can't find a way
@@ -301,8 +252,10 @@ qtModule rec {
     libunwind
   ];
 
-  buildInputs = lib.optionals stdenv.isDarwin [
+  buildInputs = [
     cups
+    cups.dev # cups-config is used in buildPhase # TODO propagatedBuildInputs?
+  ] ++ lib.optionals stdenv.isDarwin [
     sandbox
 
     # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
@@ -321,9 +274,6 @@ qtModule rec {
     '')
   ];
 
-  dontUseNinjaBuild = true;
-  dontUseNinjaInstall = true;
-
   postInstall = lib.optionalString stdenv.isLinux ''
     cat > $out/libexec/qt.conf <<EOF
     [Paths]
@@ -338,6 +288,7 @@ qtModule rec {
     maintainers = with maintainers; [ matthewbauer ];
     platforms = platforms.unix;
     # This build takes a long time; particularly on slow architectures
+    # 1 hour on 32x3.6GHz -> maybe 12 hours on 4x2.4GHz
     timeout = 24 * 3600;
   };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
index 14ec475e700f..eb39fee8766e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
@@ -1,5 +1,7 @@
 { qtModule, stdenv, lib, fetchurl
-, qtbase, qtdeclarative, qtlocation, qtmultimedia, qtsensors, qtwebchannel
+, qtbase, qtdeclarative
+#, qtlocation
+, qtmultimedia, qtsensors, qtwebchannel
 , fontconfig, libwebp, libxml2, libxslt
 , sqlite, systemd, glib, gst_all_1, cmake
 , bison, flex, gdb, gperf, perl, pkg-config, python2, ruby
@@ -7,6 +9,7 @@
 }:
 
 let
+  # TODO update
   hyphen = stdenv.mkDerivation rec {
     pname = "hyphen";
     version = "2.8.8";
@@ -23,7 +26,9 @@ let
 in
 qtModule {
   pname = "qtwebkit";
-  qtInputs = [ qtbase qtdeclarative qtlocation qtsensors ]
+  qtInputs = [ qtbase qtdeclarative
+    #qtlocation
+  qtsensors ]
     ++ lib.optional (stdenv.isDarwin && lib.versionAtLeast qtbase.version "5.9.0") qtmultimedia
     ++ lib.optional usingAnnulenWebkitFork qtwebchannel;
   buildInputs = [ fontconfig libwebp libxml2 libxslt sqlite glib gst_all_1.gstreamer gst_all_1.gst-plugins-base ]
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix b/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
index 8eec3b2daaed..747d075a8dbc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
@@ -2,21 +2,11 @@
 , qtbase
 , qtdeclarative
 , openssl
-
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
 }:
 
 qtModule {
   pname = "qtwebsockets";
   qtInputs = [ qtbase qtdeclarative ];
   outputs = [ "out" "dev" ];
-  buildInputs = [
-    openssl
-    # FIXME should be propagated by qtbase
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
-  ];
-  # FIXME qt6: set this automatically
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}"
-  '';
+  buildInputs = [ openssl ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebview.nix b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
index dccc3d6f81ea..4cf7a1c96f85 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebview.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
@@ -1,12 +1,23 @@
-{ lib, stdenv, qtModule, qtdeclarative, qtwebengine, CoreFoundation, WebKit }:
+{ lib
+, stdenv
+, qtModule
+, qtdeclarative
+, qtwebengine
+, CoreFoundation
+, WebKit
+
+/*
+# FIXME these should be propagated by qtwebengine
+, qtwebchannel
+, qtwebsockets
+, qtpositioning
+*/
+}:
 
 qtModule {
   pname = "qtwebview";
-  qtInputs = [ qtdeclarative qtwebengine ];
-  buildInputs = lib.optionals stdenv.isDarwin [
-    CoreFoundation
-    WebKit
-  ];
+  qtInputs = [ qtdeclarative qtwebengine /*qtwebchannel qtwebsockets qtpositioning*/ ];
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreFoundation WebKit ];
   outputs = [ "out" "dev" "bin" ];
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework CoreFoundation -framework WebKit";
 }
diff --git a/pkgs/development/libraries/qt-6/patch-cmake-files.regex.diff b/pkgs/development/libraries/qt-6/patch-cmake-files.regex.diff
new file mode 100644
index 000000000000..aafd7787302d
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patch-cmake-files.regex.diff
@@ -0,0 +1,80 @@
+-^# Compute the installation prefix relative to this file\.\n.*?set\(_IMPORT_PREFIX ""\)\nendif\(\)
++set(_((QT_MODULE_NAME))_NIX_OUT "((NIX_OUT_PATH))")\nset(_((QT_MODULE_NAME))_NIX_DEV "((NIX_DEV_PATH))")\nset(_((QT_MODULE_NAME))_NIX_BIN "((NIX_BIN_PATH))")
+/s
+
+-\${_IMPORT_PREFIX}/(\./)?include
++\${_((QT_MODULE_NAME))_NIX_DEV}/include
+/g
+
+-\${_IMPORT_PREFIX}/(\./)?libexec
++\${_((QT_MODULE_NAME))_NIX_OUT}/libexec
+/g
+
+-\${_IMPORT_PREFIX}/(\./)?lib
++\${_((QT_MODULE_NAME))_NIX_OUT}/lib
+/g
+
+-\${_IMPORT_PREFIX}/(\./)?plugins
++\${_((QT_MODULE_NAME))_NIX_BIN}/lib/qt-((qtCompatVersion))/plugins
+/g
+
+# all qt binaries are devTools
+-\${_IMPORT_PREFIX}/(\./)?bin
++\${_((QT_MODULE_NAME))_NIX_DEV}/bin
+/g
+
+-\${_IMPORT_PREFIX}/(\./)?mkspecs
++\${_((QT_MODULE_NAME))_NIX_DEV}/mkspecs
+/g
+
+-\${_IMPORT_PREFIX}/(\./)?qml
++\${_((QT_MODULE_NAME))_NIX_OUT}/lib/qt-((qtCompatVersion))/lib/qml
+/g
+
+-set\(_IMPORT_PREFIX\)
++set(_((QT_MODULE_NAME))_NIX_OUT)\nset(_((QT_MODULE_NAME))_NIX_DEV)\nset(_((QT_MODULE_NAME))_NIX_BIN)
+/g
+
+-\${QtBase_SOURCE_DIR}/libexec
++\${QtBase_BINARY_DIR}/libexec
+/g
+
+-\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/\${INSTALL_LIBEXECDIR}
++((NIX_OUT_PATH))/libexec
+/g
+
+-\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/\${INSTALL_BINDIR}
++((NIX_DEV_PATH))/bin
+/g
+
+-\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/\${INSTALL_DOCDIR}
++((NIX_OUT_PATH))/share/doc
+/g
+
+-\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/\${INSTALL_LIBDIR}
++((NIX_OUT_PATH))/lib
+/g
+
+-\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/\${INSTALL_MKSPECSDIR}
++((NIX_DEV_PATH))/mkspecs
+/g
+
+-\${CMAKE_CURRENT_LIST_DIR}/\.\./mkspecs
++((NIX_DEV_PATH))/mkspecs
+/g
+
+-\${CMAKE_CURRENT_BINARY_DIR}/mkspecs
++((NIX_DEV_PATH))/mkspecs
+/g
+
+-(  INTERFACE_INCLUDE_DIRECTORIES )
++  INTERFACE_LINK_DIRECTORIES "\${_((QT_MODULE_NAME))_NIX_OUT}/lib"\n\1
+/gs
+
+-\${CMAKE_CURRENT_LIST_DIR}/\.\./mkspecs
++((NIX_DEV_PATH))/mkspecs
+/g
+
+-\${CMAKE_CURRENT_BINARY_DIR}/mkspecs
++((NIX_DEV_PATH))/mkspecs
+/g
diff --git a/pkgs/development/libraries/qt-6/patch-cmake-files.sh b/pkgs/development/libraries/qt-6/patch-cmake-files.sh
new file mode 100755
index 000000000000..e8a849e568f6
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patch-cmake-files.sh
@@ -0,0 +1,59 @@
+#! /bin/sh
+
+# patch files
+
+# first group of parameters are key=val pairs
+# group delimiter: --
+# second group of parameters are files to patch
+
+# perl must be in $PATH
+
+set -eu
+
+for arg in "$@"
+do
+  [ "$arg" = "--" ] && { shift; break; }
+  echo "$0 eval $arg"
+  eval "$arg"
+  shift
+done
+
+if [ $# = 0 ]; then
+    echo "$0: no files in argv -> ignore"
+    exit 0
+fi
+
+echo "$0: patching $# files"
+
+cat <<EOF
+$0: debug:
+  REGEX_FILE = $REGEX_FILE
+  qtCompatVersion = $qtCompatVersion
+  QT_MODULE_NAME = $QT_MODULE_NAME
+  NIX_OUT_PATH = $NIX_OUT_PATH
+  NIX_DEV_PATH = $NIX_DEV_PATH
+  NIX_BIN_PATH = $NIX_BIN_PATH
+EOF
+
+echo "$0: build regex"
+
+escape_b() {
+  echo "$1" | sed 's,/,\\/,g'
+}
+
+regex="$( ( echo; cat $REGEX_FILE; echo ) | perl -p -0 -e '
+  s/\n#[^\n]*/\n/g;
+  s/\(\(qtCompatVersion\)\)/'"$qtCompatVersion"'/g;
+  s/\(\(QT_MODULE_NAME\)\)/'"$QT_MODULE_NAME"'/g;
+  s/\(\(NIX_OUT_PATH\)\)/'"$(escape_b "$NIX_OUT_PATH")"'/g;
+  s/\(\(NIX_DEV_PATH\)\)/'"$(escape_b "$NIX_DEV_PATH")"'/g;
+  s/\(\(NIX_BIN_PATH\)\)/'"$(escape_b "$NIX_BIN_PATH")"'/g;
+  s/([^\n])\//\1\\\//g;
+  s/\n-([^\n]+)\n\+([^\n]*)(?:\n\/([^\n]+))?\n/s\/\1\/\2\/\3;\n/g
+')"
+
+echo "$0: regex:"; echo "$regex" # debug
+
+#echo "$0: $# input files:"; for f in "$@"; do echo "  $f"; done # debug
+
+exec perl -00 -p -i -e "$regex" "$@"
diff --git a/pkgs/development/libraries/qt-6/qt-env.nix b/pkgs/development/libraries/qt-6/qt-env.nix
index b4a201c08cc4..75e770d918b9 100644
--- a/pkgs/development/libraries/qt-6/qt-env.nix
+++ b/pkgs/development/libraries/qt-6/qt-env.nix
@@ -7,15 +7,36 @@ buildEnv {
   pathsToLink = [ "/bin" "/mkspecs" "/include" "/lib" "/share" ];
   extraOutputsToInstall = [ "out" "dev" ];
 
+  # replace symlinks with regular files
+  # TODO fix qt.conf to make qmake work
+  # TODO Qml2Imports -> what path?
+  # TODO use hook to generate qt.conf from the caller's buildInputs?
+  #   then call: qmake -qtconf /path/to/qt.conf
+  # based on qtbase qt.conf
   postBuild = ''
     rm "$out/bin/qmake"
     cp "${qtbase.dev}/bin/qmake" "$out/bin"
+
+    rm "$out/bin/qt.conf"
     cat >"$out/bin/qt.conf" <<EOF
     [Paths]
+    ; Plugins = ${qtbase.qtPluginPrefix}
+    ; Qml2Imports = ${qtbase.qtQmlPrefix}
+    ; Documentation = ${qtbase.qtDocPrefix}
     Prefix = $out
-    Plugins = ${qtbase.qtPluginPrefix}
-    Qml2Imports = ${qtbase.qtQmlPrefix}
-    Documentation = ${qtbase.qtDocPrefix}
+    HostPrefix = $out
+    Libraries = $out/lib
+    LibraryExecutables = $out/libexec
+    ; fix qmake error: Could not find feature thread
+    ; Data has mkspecs
+    Data = $dev
+    HostData = $dev
+    ArchData = $dev
+    Binaries = $dev/bin
+    Headers = $dev/include
+    Plugins = $bin/${qtbase.qtPluginPrefix}
+    Documentation = $out/${qtbase.qtDocPrefix}
+    ; Qml2Imports = (provided by qtdeclarative)
     EOF
   '';
 }
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index fa6a26600da8..4e89fe03f5f4 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,4 +1,9 @@
-{ lib, mkDerivation, perl, cmake }:
+/*
+FIXME qimgv (etc) should not require $dev packages
+$bin paths are ok, they are needed for plugins
+*/
+
+{ lib, mkDerivation, perl, cmake, writeText }:
 
 { self, srcs, patches ? [] }:
 
@@ -14,6 +19,11 @@ let
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
+
+  patch-cmake-files-sh = ./patch-cmake-files.sh;
+  patch-cmake-files-regex-diff = ./patch-cmake-files.regex.diff;
+
+  qtCompatVersion = self.qtbase.qtCompatVersion;
 in
 
 let
@@ -32,6 +42,9 @@ drv1 = mkDerivation (args // {
   splitBuildInstallLoad = ''
     . ${./split-build-install.export.sh}
   '';
+  # FIXME this is slow: splitBuildInstallExport: storing variables
+  # -> parallel regex + track modified files (splitBuildInstall.patchedFiles.txt)
+  # or faster to patch all files?
 
   inherit pname version src;
   patches = args.patches or patches.${pname} or [];
@@ -52,6 +65,12 @@ drv1 = mkDerivation (args // {
     . ${./hooks/fix-qt-builtin-paths.sh}
   '';
 
+  # help cmake to find $dev/lib/cmake
+  setupHook = writeText "setup-hook.sh" ''
+    echo "setupHook of ${pname}: add to QT_ADDITIONAL_PACKAGES_PREFIX_PATH: $1"
+    export "QT_ADDITIONAL_PACKAGES_PREFIX_PATH=''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH:+''${QT_ADDITIONAL_PACKAGES_PREFIX_PATH}:}$1"
+  '';
+
   preConfigure = ''
     ${args.preConfigure or ""}
 
@@ -60,6 +79,8 @@ drv1 = mkDerivation (args // {
 
   dontWrapQtApps = args.dontWrapQtApps or true;
 
+  # https://stackoverflow.com/a/70875733/10440128
+
   # TODO verify for qt6: patching of pkgconfig files
   # TODO test before buildPhase if the module will produce plugins
   # FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version}
@@ -73,82 +94,50 @@ drv1 = mkDerivation (args // {
         done
     fi
 
-    # TODO refactor. same code in qtbase.nix and qtModule.nix
-    echo "patching output paths in cmake files ..."
-    moduleNAME="${lib.toUpper pname}"
-    outEscaped=$(echo $out | sed 's,/,\\/,g')
-    devEscaped=$(echo $dev | sed 's,/,\\/,g')
-    if [ -n "$bin" ]; then
-    binEscaped=$(echo $bin | sed 's,/,\\/,g') # optional plugins
-    else binEscaped=""; fi
-
-    # TODO build the perlRegex string with nix? avoid the bash escape hell
-    # or use: read -d "" perlRegex <<EOF ... EOF
-    s=""
-    s+="s/^# Compute the installation prefix relative to this file\."
-    s+="\n.*?set\(_IMPORT_PREFIX \"\"\)\nendif\(\)"
-    s+="/# NixOS was here"
-    s+="\nset(_''${moduleNAME}_NIX_OUT \"$outEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_DEV \"$devEscaped\")"
-    s+="\nset(_''${moduleNAME}_NIX_BIN \"$binEscaped\")/s;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?include/\\\''${_''${moduleNAME}_NIX_DEV}\/include/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\\\''${_''${moduleNAME}_NIX_OUT}\/libexec/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?lib/\\\''${_''${moduleNAME}_NIX_OUT}\/lib/g;" # must come after libexec
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake ...
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
-    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?qml/\\\''${_''${moduleNAME}_NIX_OUT}\/qml/g;"
-    s+="s/set\(_IMPORT_PREFIX\)"
-    s+="/set(_''${moduleNAME}_NIX_OUT)"
-    s+="\nset(_''${moduleNAME}_NIX_DEV)"
-    s+="\nset(_''${moduleNAME}_NIX_BIN)/g;"
-    s+="s/\\\''${QtBase_SOURCE_DIR}\/libexec/\\\''${QtBase_BINARY_DIR}\/libexec/g;" # QtBase_SOURCE_DIR = qtbase/$dev
-
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBEXECDIR}/$outEscaped\/libexec/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_BINDIR}/$devEscaped\/bin/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_DOCDIR}/$outEscaped\/share\/doc/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_LIBDIR}/$outEscaped\/lib/g;"
-    s+="s/\\\''${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\\\''${INSTALL_MKSPECSDIR}/$devEscaped\/mkspecs/g;"
-
-    # lib/cmake/Qt6/QtBuild.cmake
-    s+="s/\\\''${CMAKE_CURRENT_LIST_DIR}\/\.\.\/mkspecs/$devEscaped\/mkspecs/g;"
-    # lib/cmake/Qt6/QtPriHelpers.cmake
-    s+="s/\\\''${CMAKE_CURRENT_BINARY_DIR}\/mkspecs/$devEscaped\/mkspecs/g;"
-
-    #s+="s/\\\''${QtBase_SOURCE_DIR}\/lib/\\\''${QtBase_BINARY_DIR}\/lib/g;" # TODO?
-    perlRegex="$s"
-
-    echo "debug: perlRegex = $perlRegex"
-    find $dev/lib/cmake -name '*.cmake' -exec perl -00 -p -i -e "$perlRegex" '{}' \;
-    echo "rc of find = $?" # zero when perl returns nonzero?
-    # FIXME catch errors from perl: find -> xargs
-    echo "patching output paths in cmake files done"
-
-    moveQtDevTools
+    if [ -d $dev/lib/cmake ]; then
+      echo "patching output paths in $dev/lib/cmake ..."
+      find $dev/lib/cmake -name '*.cmake' -print0 \
+        | xargs -0 ${patch-cmake-files-sh} \
+        qtCompatVersion=${qtCompatVersion} \
+        QT_MODULE_NAME=${lib.toUpper pname} \
+        NIX_OUT_PATH=$out \
+        NIX_DEV_PATH=$dev \
+        NIX_BIN_PATH=$bin \
+        REGEX_FILE=${patch-cmake-files-regex-diff} --
+      echo "patching output paths in $dev/lib/cmake done"
+    fi
+
+    if [ -d $out/bin ]; then
+      # assume that all $out/bin are devTools
+      echo "move $out/bin to $dev/bin"
+      mkdir $dev || true
+      mv $out/bin $dev/bin
+    fi
 
     if [ -d $out/plugins ]; then
       if [ -z "$bin" ]; then
-        echo 'fatal error: qt module has plugins but no "bin" output'
-        echo 'listing plugins ...'
-        find $out/plugins
-        echo 'listing plugins done'
-        echo 'todo: in qtModule for ${pname}-${version}, set:'
-        echo '  outputs = [ "out" "dev" "bin" ];'
-        exit 1
+        echo 'FIXME qt module has plugins but no "bin" output'
+      fi
+      if false; then
+        # WORKAROUND cycle error
+        echo "symlinking plugins"${""/* FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version} */}
+        mkdir -p $bin/lib/qt-${self.qtbase.version}
+        ln -s -v $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
+      else
+        # TODO test: cycle error?
+        mkdir -p $bin/lib/qt-${self.qtbase.version}
+        echo "moving plugins to $bin"
+        mv $out/plugins $bin/lib/qt-${self.qtbase.version}/plugins
       fi
-      echo "moving plugins to $bin/lib/qt-${self.qtbase.version}/plugins"
-      mkdir -p $bin/lib/qt-${self.qtbase.version}
-      mv $out/plugins $bin/lib/qt-${self.qtbase.version}
     elif [ -n "$bin" ]; then
-      echo 'FIXME warning: qt module has no plugins but "bin" output'
-      echo 'todo: in qtModule for ${pname}-${version}, remove:'
-      echo '  outputs = [ "out" "dev" "bin" ];'
+      echo 'FIXME qt module has no plugins but "bin" output'
+      echo '  -> in qtModule for ${pname}-${version}, remove bin from outputs'
     fi
 
     ${args.postFixup or ""}
 
     echo "verify that all _IMPORT_PREFIX are replaced ..."
-    matches="$(find $dev/lib/cmake -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
+    matches="$(find $dev/lib/cmake -name '*.cmake' -print0 | xargs -0 grep -HnF _IMPORT_PREFIX || true)"
     if [ -n "$matches" ]; then
       echo "fatal: _IMPORT_PREFIX was not replaced in:"
       echo "$matches"
@@ -192,4 +181,13 @@ else mkDerivation (drv1.drvAttrs // {
   dontFixup = false;
   dontInstallCheck = false;
   dontDist = false;
+
+  # avoid rebuild
+  installPhase = ''
+    runHook preInstall
+    cd /build/$sourceRoot/build
+    cmake -P cmake_install.cmake
+    runHook postInstall
+  '';
+
 } // argsFull.splitBuildInstall)
diff --git a/pkgs/development/libraries/qt-6/split-build-install.export.sh b/pkgs/development/libraries/qt-6/split-build-install.export.sh
index ae5567217add..3f75f4f8c5ea 100644
--- a/pkgs/development/libraries/qt-6/split-build-install.export.sh
+++ b/pkgs/development/libraries/qt-6/split-build-install.export.sh
@@ -47,35 +47,30 @@ splitBuildInstallExport() {
   # b: /nix/store/a3vjswd3i42xy5hzxras78z0m40g9jk7xxxxxxxxxxxxx
   #               ^ outHash: 32 chars             ^ suffixEscaped: variable length
 
-  regex="s,("
+  re_grep="("
   isFirst=true
   for o in $outputs; do
     k=${o}Hash
     h=${!k}
-    if $isFirst; then isFirst=false; else regex+='|'; fi
-    regex+=$h
+    if $isFirst; then isFirst=false; else re_grep+='|'; fi
+    re_grep+=$h
   done
-  regex+=")$suffix,\1$suffixEscaped,g w /dev/stdout"
+  re_grep+=")$suffix"
 
-  echo "splitBuildInstallExport: debug: regex = $regex"
+  re_sed="s,$re_grep,\1$suffixEscaped,g"
+
+  echo "splitBuildInstallExport: debug: re_grep = $re_grep"
+  echo "splitBuildInstallExport: debug: re_sed = $re_sed"
 
-  # note: the output paths also appear in binary files = *.so, etc
-  # so we use the same length as the original path
-  # tr -d '\0': fix "ignored null byte" when replacing binary files
-  touch $out/splitBuildInstall.patchedFiles.txt
   (
-    cd $out
-    find . -type f | while read f; do
-      if [ -n "$(sed -i -E "$regex" "$f" | tr -d '\0')" ]; then
-        # file was replaced
-        echo "$f" >>$out/splitBuildInstall.patchedFiles.txt
-      fi
-    done
+    cd "$out"
+    grep -r -l -Z -E "$re_grep" | tee "$out/splitBuildInstall.patchedFiles.txt" | xargs -0 sed -i -E "$re_sed"
   )
-  n=$(wc -l $out/splitBuildInstall.patchedFiles.txt | cut -d' ' -f1)
-  if [ "$n" = '0' ]; then
+
+  n=$(stat -c%s $out/splitBuildInstall.patchedFiles.txt)
+  if [ $n = 0 ]; then
     echo "splitBuildInstallExport: fatal error: no install paths were replaced"
     exit 1
   fi
-  echo "splitBuildInstallExport: replaced install paths in $n files. see $out/splitBuildInstall.patchedFiles.txt"
+  echo "splitBuildInstallExport: replaced install paths. see $out/splitBuildInstall.patchedFiles.txt"
 }
diff --git a/pkgs/development/libraries/qt-6/split-build-install.import.sh b/pkgs/development/libraries/qt-6/split-build-install.import.sh
index fa6e2ccc79e9..51e1858aea13 100644
--- a/pkgs/development/libraries/qt-6/split-build-install.import.sh
+++ b/pkgs/development/libraries/qt-6/split-build-install.import.sh
@@ -31,35 +31,19 @@ splitBuildInstallImport() {
   done
 
   echo "splitBuildInstallImport: debug: regex:"
-  regexList=()
+  regexStr=""
   isFirst=true
   for o in $outputs; do
     a=${o}Hash
     b=${o}HashNew
-    regex="s,${!a}$suffixEscaped,${!b}$suffix,g"
+    regex="s,${!a}$suffixEscaped,${!b}$suffix,g;"
     echo "  $o: $regex"
-    regexList+=("$regex")
+    regexStr+="$regex"
   done
 
   (
     cd /build
-    cat $src/splitBuildInstall.patchedFiles.txt | while read f
-    do
-      [ "$f" = './env-vars' ] && continue
-      if [ ! -e "$f" ]; then
-        echo "splitBuildInstallImport: fatal error: no such file: $f"
-        exit 1
-      fi
-      if [ -z "$(
-        for regex in "${regexList[@]}"; do
-          sed -i -E "$regex w /dev/stdout" "$f" | tr -d '\0'
-        done
-      )" ]; then
-        echo "splitBuildInstallImport: fatal error: no paths replaced in $f"
-        exit 1
-      #else echo "replaced $(echo "$sedOutput" | wc -l | cut -d' ' -f1) paths in $f"
-      fi
-    done
+    cat $src/splitBuildInstall.patchedFiles.txt | xargs -0 sed -i "$regexStr"
   )
 
   if false; then
@@ -77,7 +61,7 @@ splitBuildInstallImport() {
     echo "splitBuildInstallImport: test replacement of old hashes ..."
     echo "  regex = $regex"
 
-    grepResult="$(find /build -type f -not -path /build/env-vars -exec grep -HnEa "$regex" '{}' \;)"
+    grepResult="$(find /build -type f -not -path /build/env-vars -print0 | xargs -0 grep -HnEa "$regex" || true)"
     if [ -n "$grepResult" ]; then
     echo "splitBuildInstallImport: fatal error: some hashes were not replaced:"
     echo "$grepResult"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cea017214558..087e35cd0c24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19752,7 +19752,7 @@ with pkgs;
   qt62 = recurseIntoAttrs (makeOverridable
     (import ../development/libraries/qt-6/6.2) {
       inherit newScope;
-      inherit lib stdenv fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper;
+      inherit lib stdenv fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper writeText;
       inherit bison cups dconf harfbuzz libGL perl cmake gtk3;
       inherit (gst_all_1) gstreamer gst-plugins-base;
       inherit llvmPackages_5 darwin;
