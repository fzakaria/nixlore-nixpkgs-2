From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] qt-6.qtbase: force opencv WIP DRAFT
Date: Sat, 16 Oct 2021 14:44:51 +0000
Message-ID: <141883.patch.78fc053c6abb@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/78fc053c6abbc94bc42b356e27ca2805a0123237
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencv maybe not implemented in qt6

also: enable more features in qtbase
---
 pkgs/development/libraries/openvg/default.nix |  9 ++++++-
 .../libraries/qt-6/modules/qtbase.nix         | 26 ++++++++++++++++---
 2 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
index 0d00bf64b8da..7c80f6444f40 100644
--- a/pkgs/development/libraries/openvg/default.nix
+++ b/pkgs/development/libraries/openvg/default.nix
@@ -23,7 +23,6 @@ rec {
     nativeBuildInputs = [ cmake ];
 
     buildInputs = [
-      #libGL # -> libglvnd
       libGLU
       freeglut
       libglvnd # GL/glx.h
@@ -33,10 +32,17 @@ rec {
     ];
 
     src = fetchFromGitHub {
+      /*
       owner = "vpxyz";
       repo = "ShivaVG";
       rev = "e0da00336ae731ad76d93312a8542a079a39cd9d";
       sha256 = "IrzIMggjwoEppJ0pL+vrPbRpo3anvxt/784AZYD5eXo=";
+      */
+      # https://github.com/vpxyz/ShivaVG/pull/4
+      owner = "milahu";
+      repo = "ShivaVG";
+      rev = "a30c5bce2c6ca0d17f230b6c65687e452536f90a";
+      sha256 = "stMJ8e02q+shZAsfCD9rC7CVnoVcs9gGH7Ym92PJHB0=";
     };
 
     cmakeFlags = [ "-DBUILD_ALL_EXAMPLES=no" ]; # 20 seconds vs 320 seconds
@@ -67,6 +73,7 @@ rec {
 
     nativeBuildInputs = [ autoconf automake libtool ];
     buildInputs = [
+      # TODO libGL -> libglvnd?
       libGL
       libGLU
       glew
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 7d9d8c06a062..2d6572971583 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation {
   inherit qtCompatVersion src version;
   debug = debugSymbols;
 
+  #cmakeFlags = [ "--debug-output" ]; # noisy
+
   propagatedBuildInputs = [
     libxml2 libxslt openssl sqlite sqlite.out sqlite.dev zlib
     unixODBC
@@ -209,13 +211,21 @@ stdenv.mkDerivation {
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
 
   setOutputFlags = false;
+
   # out-of-tree build in $PWD/build
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/build/lib:$PWD/build/plugins/platforms''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
-
+    export LD_LIBRARY_PATH="${openvg.shivavg}/lib:$LD_LIBRARY_PATH"
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QT_PLUGIN_PREFIX=\"$qtPluginPrefix\""
-
-    # TODO patch /bin/ls
+  '' +
+    # enable openvg. experimental. maybe not implemented
+    # testing qt openvg: https://bugreports.qt.io/browse/QTBUG-25720
+    # qtperf6 -graphicssystem openvg
+    # qtperf6 -graphicssystem OpenVG
+    # qtperf6 -graphicssystem ShivaVG
+  ''
+    sed -i 's,#### Tests,qt_find_package(OpenVG PROVIDED_TARGETS OpenVG::OpenVG MODULE_NAME gui QMAKE_LIB openvg MARK_OPTIONAL)\n\n&,' src/gui/configure.cmake
+    sed -i 's,CONDITION libs.openvg OR FIXME,CONDITION QT_FEATURE_library AND QT_FEATURE_opengl AND OpenVG_FOUND,' src/gui/configure.cmake
   '';
 
   postConfigure = ''
@@ -281,7 +291,15 @@ stdenv.mkDerivation {
     "-system-proxies"
     "-pkg-config"
     "-ccache" # FIXME Using ccache: no
-    "-openvg" # TODO requires GL -> not on darwin
+
+    "-openvg" # FIXME remove? no effect?
+    # qtbase/src/gui/qt_cmdline.cmake:26:qt_commandline_option(openvg TYPE boolean)
+    # qtbase/src/gui/configure.cmake:1208:qt_configure_add_summary_entry(ARGS "openvg")
+
+    "-journald"
+    "-sctp"
+    "-libproxy"
+    "-sqlite" "system"
 
     "-gui"
     "-widgets"
