From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiscamera: fix build, binaries and udev rules
Date: Tue, 14 Jun 2022 15:27:51 +0000
Message-ID: <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
In-Reply-To: <177658@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658/commits/7b074066b69e3673be2f0a7c7f403301fb6d141a
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 -  Patche the source code so that it builds with gcc11.
    This avoid runtime issues loading C++ gstreamer plugins
    requiring more recent libc++std.
 -  Patch udev rules
 -  Add our own out as GST plugin path and GI plugin path
 -  Fix 'tcam-capture' qt gui
 -  Add a `withGui` flag to opt out of gui build / support.
 -  Add missing `libzstd` which resulted in build time warnings.
---
 ...olatile-usage-with-g_once_init_enter.patch | 27 ++++++++++++
 pkgs/os-specific/linux/tiscamera/default.nix  | 44 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 70 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/tiscamera/0001-Remove-wrong-volatile-usage-with-g_once_init_enter.patch

diff --git a/pkgs/os-specific/linux/tiscamera/0001-Remove-wrong-volatile-usage-with-g_once_init_enter.patch b/pkgs/os-specific/linux/tiscamera/0001-Remove-wrong-volatile-usage-with-g_once_init_enter.patch
new file mode 100644
index 000000000000..7489f6b62305
--- /dev/null
+++ b/pkgs/os-specific/linux/tiscamera/0001-Remove-wrong-volatile-usage-with-g_once_init_enter.patch
@@ -0,0 +1,27 @@
+From d0c20ee4f76aedfbade27f0764f53b2f761c52e8 Mon Sep 17 00:00:00 2001
+From: Raymond Gauthier <jraygauthier@gmail.com>
+Date: Wed, 15 Jun 2022 11:37:21 -0400
+Subject: [PATCH] Remove wrong volatile usage with g_once_init_enter
+
+This fixes the following compiler error we get with gcc 11:
+'__atomic_load' must not be a pointer to a 'volatile' type.
+---
+ src/gstreamer-1.0/gstmetatcamstatistics.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/gstreamer-1.0/gstmetatcamstatistics.cpp b/src/gstreamer-1.0/gstmetatcamstatistics.cpp
+index 33637238..55575674 100644
+--- a/src/gstreamer-1.0/gstmetatcamstatistics.cpp
++++ b/src/gstreamer-1.0/gstmetatcamstatistics.cpp
+@@ -19,7 +19,7 @@
+ 
+ GType tcam_statistics_meta_api_get_type (void)
+ {
+-    static volatile GType type;
++    static GType type;
+     static const gchar* tags[] = {"id", "val", NULL};
+ 
+     if (g_once_init_enter(&type))
+-- 
+2.31.1
+
diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
index 1182aead36be..2687a9105d53 100644
--- a/pkgs/os-specific/linux/tiscamera/default.nix
+++ b/pkgs/os-specific/linux/tiscamera/default.nix
@@ -3,10 +3,12 @@
 , fetchFromGitHub
 , cmake
 , pkg-config
+, runtimeShell
 , pcre
 , tinyxml
 , libusb1
 , libzip
+, zstd
 , glib
 , gobject-introspection
 , gst_all_1
@@ -18,8 +20,12 @@
 , libuuid
 , wrapGAppsHook
 , catch2
+, withGui ? true
+, libsForQt5
 }:
 
+with lib;
+
 stdenv.mkDerivation rec {
   pname = "tiscamera";
   version = "0.13.1";
@@ -33,6 +39,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     cp ${catch2}/include/catch2/catch.hpp external/catch/catch.hpp
+
+    substituteInPlace ./data/udev/80-theimagingsource-cameras.rules.in \
+      --replace "/bin/sh" "${runtimeShell}/bin/sh" \
+      --replace "typically /usr/bin/" "" \
+      --replace "typically /usr/share/theimagingsource/tiscamera/uvc-extension/" ""
   '';
 
   nativeBuildInputs = [
@@ -40,6 +51,8 @@ stdenv.mkDerivation rec {
     pkg-config
     python3Packages.wrapPython
     wrapGAppsHook
+  ] ++ optionals withGui [
+    libsForQt5.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -47,23 +60,36 @@ stdenv.mkDerivation rec {
     tinyxml
     libusb1
     libzip
+    zstd
     glib
     gobject-introspection
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
     libwebcam
     libunwind
     elfutils
     orc
     libuuid
     python3Packages.python
+  ] ++ optionals withGui [
     python3Packages.pyqt5
+    libsForQt5.qtbase
   ];
 
-  pythonPath = with python3Packages; [ pyqt5 pygobject3 ];
+  pythonPath = [
+    python3Packages.pygobject3
+  ] ++ optionals withGui [
+    python3Packages.pyqt5
+  ];
 
   propagatedBuildInputs = pythonPath;
 
+  patches = [
+    ./0001-Remove-wrong-volatile-usage-with-g_once_init_enter.patch
+  ];
+
   cmakeFlags = [
     "-DBUILD_ARAVIS=OFF" # For GigE support. Won't need it as our camera is usb.
     "-DBUILD_GST_1_0=ON"
@@ -71,6 +97,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_V4L2=ON"
     "-DBUILD_LIBUSB=ON"
     "-DBUILD_TESTS=ON"
+    "-DTCAM_BUILD_WITH_GUI=${if withGui then "ON" else "OFF"}"
     "-DTCAM_INSTALL_UDEV=${placeholder "out"}/lib/udev/rules.d"
     "-DTCAM_INSTALL_UVCDYNCTRL=${placeholder "out"}/share/uvcdynctrl/data/199e"
     "-DTCAM_INSTALL_GST_1_0=${placeholder "out"}/lib/gstreamer-1.0"
@@ -90,11 +117,24 @@ stdenv.mkDerivation rec {
   # gstreamer tests requires, besides gst-plugins-bad, plugins installed by this expression.
   checkPhase = "ctest --force-new-ctest-process -E gstreamer";
 
+  # wrapGAppsHook: make sure we add ourselves to the introspection
+  # and gstreamer paths.
+  GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
+  GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
+
+  QT_PLUGIN_PATH = optionalString withGui "${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}";
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
   postFixup = ''
     wrapPythonPrograms "$out $pythonPath"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "The Linux sources and UVC firmwares for The Imaging Source cameras";
     homepage = "https://github.com/TheImagingSource/tiscamera";
     license = with licenses; [ asl20 ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ab652f0b961..3ca09c2cb69f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20889,7 +20889,7 @@ with pkgs;
 
   tinyxml-2 = callPackage ../development/libraries/tinyxml-2 { };
 
-  tiscamera = callPackage ../os-specific/linux/tiscamera { stdenv = gcc10StdenvCompat; };
+  tiscamera = callPackage ../os-specific/linux/tiscamera { };
 
   tivodecode = callPackage ../applications/video/tivodecode { };
 
