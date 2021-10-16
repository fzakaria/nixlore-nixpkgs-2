From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] qt-6: remove missing modules
Date: Sat, 16 Oct 2021 14:44:42 +0000
Message-ID: <141883.patch.44c8606db862@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/44c8606db86231cc6b10575e850c867bc3830a1b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            | 21 +++++--------------
 .../libraries/qt-6/modules/qtgamepad.nix      |  8 -------
 .../qt-6/modules/qtgraphicaleffects.nix       |  7 -------
 .../libraries/qt-6/modules/qtmacextras.nix    | 10 ---------
 .../libraries/qt-6/modules/qtmultimedia.nix   |  2 +-
 .../qt-6/modules/qtquickcontrols.nix          |  6 ------
 .../qt-6/modules/qtquickcontrols2.nix         |  7 -------
 .../libraries/qt-6/modules/qtscript.nix       |  6 ------
 .../libraries/qt-6/modules/qtspeech.nix       |  7 -------
 .../libraries/qt-6/modules/qtwayland.nix      |  4 ++--
 .../libraries/qt-6/modules/qtwebengine.nix    |  6 +++---
 .../libraries/qt-6/modules/qtwebglplugin.nix  |  6 ------
 .../libraries/qt-6/modules/qtx11extras.nix    |  6 ------
 .../libraries/qt-6/modules/qtxmlpatterns.nix  |  7 -------
 14 files changed, 11 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtgamepad.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtgraphicaleffects.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtmacextras.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtquickcontrols.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtquickcontrols2.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtscript.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtspeech.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtwebglplugin.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtx11extras.nix
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtxmlpatterns.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 69e9d4c33470..52a4e8129157 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -191,22 +191,15 @@ let
       qtconnectivity = callPackage ../modules/qtconnectivity.nix {};
       qtdeclarative = callPackage ../modules/qtdeclarative.nix {};
       qtdoc = callPackage ../modules/qtdoc.nix {};
-      qtgamepad = callPackage ../modules/qtgamepad.nix {};
-      qtgraphicaleffects = callPackage ../modules/qtgraphicaleffects.nix {};
       qtimageformats = callPackage ../modules/qtimageformats.nix {};
       qtlocation = callPackage ../modules/qtlocation.nix {};
-      qtmacextras = callPackage ../modules/qtmacextras.nix {};
       qtmultimedia = callPackage ../modules/qtmultimedia.nix {
         inherit gstreamer gst-plugins-base;
       };
       qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
-      qtquickcontrols = callPackage ../modules/qtquickcontrols.nix {};
-      qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
-      qtscript = callPackage ../modules/qtscript.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
       qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
-      qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
       qtscxml = callPackage ../modules/qtscxml.nix {};
       qttools = callPackage ../modules/qttools.nix {};
@@ -221,7 +214,6 @@ let
         inherit (darwin.apple_sdk.frameworks) ApplicationServices AVFoundation Foundation ForceFeedback GameController AppKit
           ImageCaptureCore CoreBluetooth IOBluetooth CoreWLAN Quartz Cocoa LocalAuthentication;
       };
-      qtwebglplugin = callPackage ../modules/qtwebglplugin.nix {};
       qtwebkit = callPackage ../modules/qtwebkit.nix {
         inherit (darwin) ICU;
         inherit (darwin.apple_sdk.frameworks) OpenGL;
@@ -230,18 +222,15 @@ let
       qtwebview = callPackage ../modules/qtwebview.nix {
         inherit (darwin.apple_sdk.frameworks) CoreFoundation WebKit;
       };
-      qtx11extras = callPackage ../modules/qtx11extras.nix {};
-      qtxmlpatterns = callPackage ../modules/qtxmlpatterns.nix {};
 
       env = callPackage ../qt-env.nix {};
       full = env "qt-full-${qtbase.version}" ([
-        qt3d qtcharts qtconnectivity qtdeclarative qtdoc qtgraphicaleffects
-        qtimageformats qtlocation qtmultimedia qtquickcontrols qtquickcontrols2
-        qtscript qtsensors qtserialport qtsvg qttools qttranslations
+        qt3d qtcharts qtconnectivity qtdeclarative qtdoc
+        qtimageformats qtlocation qtmultimedia
+        qtsensors qtserialport qtsvg qttools qttranslations
         qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
-        qtwebview qtx11extras qtxmlpatterns
-      ] ++ lib.optional (!stdenv.isDarwin) qtwayland
-        ++ lib.optional stdenv.isDarwin qtmacextras);
+        qtwebview
+      ] ++ lib.optional (!stdenv.isDarwin) qtwayland);
 
       qmake = makeSetupHook {
         deps = [ self.qtbase.dev ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtgamepad.nix b/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
deleted file mode 100644
index 2bc1d8d1ea87..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ qtModule, qtbase, qtdeclarative, pkg-config }:
-
-qtModule {
-  pname = "qtgamepad";
-  qtInputs = [ qtbase qtdeclarative ];
-  nativeBuildInputs = [ pkg-config ];
-  outputs = [ "out" "dev" "bin" ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtgraphicaleffects.nix b/pkgs/development/libraries/qt-6/modules/qtgraphicaleffects.nix
deleted file mode 100644
index c90280090b8e..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtgraphicaleffects.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ qtModule, qtdeclarative }:
-
-qtModule {
-  pname = "qtgraphicaleffects";
-  qtInputs = [ qtdeclarative ];
-  outputs = [ "out" "dev" ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtmacextras.nix b/pkgs/development/libraries/qt-6/modules/qtmacextras.nix
deleted file mode 100644
index 30e363cff59a..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtmacextras.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, qtModule, qtbase }:
-
-qtModule {
-  pname = "qtmacextras";
-  qtInputs = [ qtbase ];
-  meta = with lib; {
-    maintainers = with maintainers; [ periklis ];
-    platforms = platforms.darwin;
-  };
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index d7204d724458..dfb683309582 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -16,7 +16,7 @@ qtModule {
   qtInputs = [ qtbase qtdeclarative ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
-    ++ lib.optionals stdenv.isLinux [ alsa-lib wayland ]
+    ++ lib.optionals stdenv.isLinux [ alsa-lib wayland ];
   outputs = [ "bin" "dev" "out" ];
   qmakeFlags = [ "GST_VERSION=1.0" ];
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lobjc";
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickcontrols.nix b/pkgs/development/libraries/qt-6/modules/qtquickcontrols.nix
deleted file mode 100644
index 6c85a91fb78c..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtquickcontrols.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ qtModule, qtdeclarative }:
-
-qtModule {
-  pname = "qtquickcontrols";
-  qtInputs = [ qtdeclarative ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickcontrols2.nix b/pkgs/development/libraries/qt-6/modules/qtquickcontrols2.nix
deleted file mode 100644
index a50ad9e2a304..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtquickcontrols2.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ qtModule, qtdeclarative }:
-
-qtModule {
-  pname = "qtquickcontrols2";
-  qtInputs = [ qtdeclarative ];
-  outputs = [ "out" "dev" "bin" ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtscript.nix b/pkgs/development/libraries/qt-6/modules/qtscript.nix
deleted file mode 100644
index e7ce86b74a68..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtscript.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ qtModule, qtbase, qttools }:
-
-qtModule {
-  pname = "qtscript";
-  qtInputs = [ qtbase qttools ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
deleted file mode 100644
index d2748ba8d4c5..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtspeech.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ qtModule }:
-
-qtModule {
-  pname = "qtspeech";
-  qtInputs = [ ];
-  outputs = [ "out" "dev" ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 1bd1adedaf04..9eb4a7d686b7 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,8 +1,8 @@
-{ qtModule, qtbase, qtquickcontrols, wayland, pkg-config }:
+{ qtModule, qtbase, wayland, pkg-config }:
 
 qtModule {
   pname = "qtwayland";
-  qtInputs = [ qtbase qtquickcontrols ];
+  qtInputs = [ qtbase ];
   buildInputs = [ wayland ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [ "out" "dev" "bin" ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 35dd350ca1bc..2ddc089eb059 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -1,5 +1,5 @@
 { qtModule
-, qtdeclarative, qtquickcontrols, qtlocation, qtwebchannel
+, qtdeclarative, qtlocation, qtwebchannel
 
 , bison, coreutils, flex, git, gperf, ninja, pkg-config, python2, which
 , nodejs, qtbase, perl
@@ -27,7 +27,7 @@
 
 qtModule {
   pname = "qtwebengine";
-  qtInputs = [ qtdeclarative qtquickcontrols qtlocation qtwebchannel ];
+  qtInputs = [ qtdeclarative qtlocation qtwebchannel ];
   nativeBuildInputs = [
     bison coreutils flex git gperf ninja pkg-config python2 which gn nodejs
   ] ++ lib.optional stdenv.isDarwin xcbuild;
@@ -93,7 +93,7 @@ qtModule {
     --replace "audit_token_to_pid(request.trailer.msgh_audit)" "request.trailer.msgh_audit.val[5]"
   substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/mach/mach_message.cc \
     --replace "audit_token_to_pid(audit_trailer->msgh_audit)" "audit_trailer->msgh_audit.val[5]"
-  '';
+  '');
 
   NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
     # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebglplugin.nix b/pkgs/development/libraries/qt-6/modules/qtwebglplugin.nix
deleted file mode 100644
index d8fd7a692370..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtwebglplugin.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ qtModule, qtbase, qtwebsockets }:
-
-qtModule {
-  pname = "qtwebglplugin";
-  qtInputs = [ qtbase qtwebsockets ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtx11extras.nix b/pkgs/development/libraries/qt-6/modules/qtx11extras.nix
deleted file mode 100644
index ad743523bb00..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtx11extras.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ qtModule, qtbase }:
-
-qtModule {
-  pname = "qtx11extras";
-  qtInputs = [ qtbase ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtxmlpatterns.nix b/pkgs/development/libraries/qt-6/modules/qtxmlpatterns.nix
deleted file mode 100644
index c602b1e39d2d..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtxmlpatterns.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ qtModule, qtbase, qtdeclarative }:
-
-qtModule {
-  pname = "qtxmlpatterns";
-  qtInputs = [ qtbase qtdeclarative ];
-  devTools = [ "bin/xmlpatterns" "bin/xmlpatternsvalidator" ];
-}
