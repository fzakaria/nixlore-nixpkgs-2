From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] [wip] tde.tqtinterface: init
Date: Mon, 26 Jun 2023 15:11:24 +0000
Message-ID: <239953.patch.208ee48c4870@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/208ee48c4870e92add8d04e16d509c3c85278e72
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning: it includes a very questionable patch that uses black magic to
circumvent the bugs on pkg-config generation.
---
 pkgs/desktops/tde/default.nix                 |  1 +
 .../desktops/tde/tqtinterface/0001-fixup.diff | 51 +++++++++++++++++++
 pkgs/desktops/tde/tqtinterface/default.nix    | 42 +++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 pkgs/desktops/tde/tqtinterface/0001-fixup.diff
 create mode 100644 pkgs/desktops/tde/tqtinterface/default.nix

diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
index ac95e5e2a6c6..9d026a7629e0 100644
--- a/pkgs/desktops/tde/default.nix
+++ b/pkgs/desktops/tde/default.nix
@@ -21,5 +21,6 @@ in {
 
   tde-cmake = callPackage ./tde-cmake { };
   tqt3 = callPackage ./tqt3 { };
+  tqtinterface = callPackage ./tqtinterface { };
 
 })
diff --git a/pkgs/desktops/tde/tqtinterface/0001-fixup.diff b/pkgs/desktops/tde/tqtinterface/0001-fixup.diff
new file mode 100644
index 000000000000..8e97cde4f10f
--- /dev/null
+++ b/pkgs/desktops/tde/tqtinterface/0001-fixup.diff
@@ -0,0 +1,51 @@
+diff -Naur tqtinterface-trinity-14.1.1_old/CMakeLists.txt tqtinterface-trinity-14.1.1_new/CMakeLists.txt
+--- tqtinterface-trinity-14.1.1_old/CMakeLists.txt	2023-10-09 05:03:15.000000000 -0300
++++ tqtinterface-trinity-14.1.1_new/CMakeLists.txt	2023-11-30 23:29:31.742095231 -0300
+@@ -32,7 +32,7 @@
+ include( CheckCSourceCompiles   )
+ include( CheckCXXSourceCompiles )
+ 
+-include( GNUInstallDirs OPTIONAL )
++include( GNUInstallDirs )
+ 
+ 
+ ##### include our cmake modules
+@@ -47,17 +47,11 @@
+ 
+ ##### install paths setup
+ 
+-tde_setup_install_path( EXEC_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}" )
+-tde_setup_install_path( BIN_INSTALL_DIR     "${EXEC_INSTALL_PREFIX}/bin" )
+-
+-if( CMAKE_INSTALL_LIBDIR )
+-   tde_setup_install_path( LIB_INSTALL_DIR  "${EXEC_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}" )
+- else()
+-   tde_setup_install_path( LIB_INSTALL_DIR  "${EXEC_INSTALL_PREFIX}/lib${LIB_SUFFIX}" )
+-endif()
+-
+-tde_setup_install_path( INCLUDE_INSTALL_DIR   "${CMAKE_INSTALL_PREFIX}/include/tqt" )
+-tde_setup_install_path( PKGCONFIG_INSTALL_DIR "${LIB_INSTALL_DIR}/pkgconfig" )
++tde_setup_install_path( EXEC_INSTALL_PREFIX    "${CMAKE_INSTALL_PREFIX}" )
++tde_setup_install_path( BIN_INSTALL_DIR        "${CMAKE_INSTALL_FULL_BINDIR}" )
++tde_setup_install_path( LIB_INSTALL_DIR        "${CMAKE_INSTALL_FULL_LIBDIR}" )
++tde_setup_install_path( INCLUDE_INSTALL_DIR   "${CMAKE_INSTALL_FULL_INCLUDEDIR}" )
++tde_setup_install_path( PKGCONFIG_INSTALL_DIR "${CMAKE_INSTALL_FULL_LIBDIR}/pkgconfig")
+ 
+ 
+ ##### optional stuff
+diff -Naur tqtinterface-trinity-14.1.1_old/qtinterface/CMakeLists.txt tqtinterface-trinity-14.1.1_new/qtinterface/CMakeLists.txt
+--- tqtinterface-trinity-14.1.1_old/qtinterface/CMakeLists.txt	2023-10-09 05:03:15.000000000 -0300
++++ tqtinterface-trinity-14.1.1_new/qtinterface/CMakeLists.txt	2023-11-30 23:09:05.157168963 -0300
+@@ -114,9 +114,9 @@
+ 
+ ##### tqt pkgconfig #############################
+ 
+-string( REGEX REPLACE "^${CMAKE_INSTALL_PREFIX}" "\${prefix}" PC_EXEC_PREFIX ${EXEC_INSTALL_PREFIX} )
+-string( REGEX REPLACE "^${CMAKE_INSTALL_PREFIX}" "\${prefix}" PC_INCLUDE_DIR ${INCLUDE_INSTALL_DIR} )
+-string( REGEX REPLACE "^${CMAKE_INSTALL_PREFIX}" "\${prefix}" PC_LIB_DIR ${LIB_INSTALL_DIR} )
++cmake_path(APPEND PC_EXEC_PREFIX "\${prefix}" "")
++cmake_path(APPEND PC_INCLUDE_DIR "\${prefix}" "${CMAKE_INSTALL_INCLUDEDIR}")
++cmake_path(APPEND PC_LIB_DIR     "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")
+ 
+ unset( PC_TQT_LIBRARIES )
+ foreach( _lib ${TQT_LIBRARIES} )
diff --git a/pkgs/desktops/tde/tqtinterface/default.nix b/pkgs/desktops/tde/tqtinterface/default.nix
new file mode 100644
index 000000000000..5d3657e89b0d
--- /dev/null
+++ b/pkgs/desktops/tde/tqtinterface/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, tde
+, cmake
+, coreutils
+, libuuid
+, mesa
+, pkg-config
+, which
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit (tde.mkTDEComponent tde.sources.tqtinterface)
+    pname version src;
+
+  patches = [
+    ./0001-fixup.diff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    coreutils
+    pkg-config
+    which
+  ];
+
+  buildInputs = [
+    tde.tqt3
+    tde.tde-cmake
+    libuuid
+    mesa
+  ];
+
+  cmakeFlags = [
+    "-DQT_VERSION=3"
+    "-DQT_PREFIX_DIR=${tde.tqt3}"
+    "-DQT_INCLUDE_DIR=${lib.getDev tde.tqt3}/include"
+    "-DMOC_EXECUTABLE=${lib.getBin tde.tqt3}/bin/tqmoc"
+  ];
+
+  meta = (tde.mkTDEComponent tde.sources.tqtinterface).meta;
+})
