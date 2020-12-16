From: "Hunter Jones" <hjones2199@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indilib: use relative flags to prevent nested store library paths
Date: Wed, 16 Dec 2020 21:35:43 +0000
Message-ID: <107062.patch.1373cf65dbae@nixpkgs.nixlore.dev>
In-Reply-To: <107062@nixpkgs.nixlore.dev>
References: <107062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107062/commits/1373cf65dbaef8d7682a2dcb2d906eb123357855
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/indilib/default.nix | 22 ++++++-------------
 .../libraries/indilib/udev-dir.patch          | 11 ----------
 2 files changed, 7 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/libraries/indilib/udev-dir.patch

diff --git a/pkgs/development/libraries/indilib/default.nix b/pkgs/development/libraries/indilib/default.nix
index 1635827340e2..70cd21c52ea1 100644
--- a/pkgs/development/libraries/indilib/default.nix
+++ b/pkgs/development/libraries/indilib/default.nix
@@ -23,24 +23,16 @@ stdenv.mkDerivation rec {
     sha256 = "0cy9l1vpsnfilxslvmn88hhq8iw8cnx3xpbnl78c0dgjyfv5xmhz";
   };
 
-  patches = [
-    ./udev-dir.patch
-  ];
+  nativeBuildInputs = [ cmake ];
 
-  nativeBuildInputs = [
-    cmake
+  buildInputs = [
+    curl cfitsio zlib boost gsl
+    fftw libnova libjpeg libusb1
   ];
 
-  buildInputs = [
-    curl
-    cfitsio
-    libusb1
-    zlib
-    boost
-    libnova
-    libjpeg
-    gsl
-    fftw
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/indilib/udev-dir.patch b/pkgs/development/libraries/indilib/udev-dir.patch
deleted file mode 100644
index 701680012914..000000000000
--- a/pkgs/development/libraries/indilib/udev-dir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- indi-1.8.6/CMakeLists.txt	2020-08-21 05:56:59.000000000 -0500
-+++ CMakeLists.txt	2020-11-01 12:50:57.621293870 -0600
-@@ -77,7 +77,7 @@
- ## the following are directories where stuff will be installed to
- set(INCLUDE_INSTALL_DIR      "${CMAKE_INSTALL_PREFIX}/include/")
- set(PKGCONFIG_INSTALL_PREFIX "${CMAKE_INSTALL_LIBDIR}/pkgconfig/")
--set(UDEVRULES_INSTALL_DIR "/lib/udev/rules.d" CACHE STRING "Base directory for udev rules")
-+set(UDEVRULES_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib/udev/rules.d" CACHE STRING "Base directory for udev rules")
- 
- set(PKG_CONFIG_LIBDIR ${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR})
- 
