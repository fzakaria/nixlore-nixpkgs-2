From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] flann: 1.9.1 -> 1.9.2
Date: Wed, 05 Apr 2023 12:45:40 +0000
Message-ID: <224817.patch.76094c2588dd@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/76094c2588dda3d3e63c64c616beda94fa6ed8b4
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix             | 67 +++++++------------
 .../fl/flann/pkg-config-lz4-expand-list.patch | 41 ++++++++++++
 .../fl/flann/pkg-config-requires.patch        |  8 +++
 3 files changed, 72 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/fl/flann/pkg-config-lz4-expand-list.patch
 create mode 100644 pkgs/by-name/fl/flann/pkg-config-requires.patch

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index 927bd483654a..1114f43e8f5e 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -8,66 +8,45 @@
   python3,
   stdenv,
   unzip,
+  llvmPackages,
   enablePython ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flann";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "flann-lib";
     repo = "flann";
-    rev = finalAttrs.version;
-    sha256 = "13lg9nazj5s9a41j61vbijy04v6839i67lqd925xmxsbybf36gjc";
+    tag = finalAttrs.version;
+    hash = "sha256-5GCz28CbnPDQhEz6axFiQZMmOasd2Rph4a/bMQ53T2Q=";
   };
 
   patches = [
-    # Patch HDF5_INCLUDE_DIR -> HDF_INCLUDE_DIRS.
+    # Add "Requires:" to generated pkg-config file, see https://github.com/flann-lib/flann/pull/481
+    ./pkg-config-requires.patch
+
+    # Patch HDF5_INCLUDE_DIR -> HDF5_INCLUDE_DIRS.
     (fetchpatch {
       url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0001-Updated-fix-cmake-hdf5.patch";
       sha256 = "yM1ONU4mu6lctttM5YcSTg8F344TNUJXwjxXLqzr5Pk=";
     })
-    # Patch no-source library workaround that breaks on CMake > 3.11.
-    (fetchpatch {
-      url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0001-src-cpp-fix-cmake-3.11-build.patch";
-      sha256 = "REsBnbe6vlrZ+iCcw43kR5wy2o6q10RM73xjW5kBsr4=";
-    })
-  ]
-  ++ lib.optionals (!stdenv.cc.isClang) [
-    # Avoid the bundled version of LZ4 and instead use the system one.
-    (fetchpatch {
-      url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0003-Use-system-version-of-liblz4.patch";
-      sha256 = "xi+GyFn9PEjLgbJeAIEmsbp7ut9G9KIBkVulyT3nfsg=";
-    })
+
     # Fix LZ4 string separator issue, see: https://github.com/flann-lib/flann/pull/480
-    (fetchpatch {
-      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";
-      sha256 = "qt8h576Gn8uR7+T9u9bEBIRz6e6AoTKpa1JfdZVvW9s=";
-    })
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    # Fix build with Clang 16.
-    (fetchpatch {
-      url = "https://github.com/flann-lib/flann/commit/be80cefa69b314a3d9e1ab971715e84145863ebb.patch";
-      hash = "sha256-4SUKzQCm0Sx8N43Z6ShuMbgbbe7q8b2Ibk3WgkB0qa4=";
-    })
+    ./pkg-config-lz4-expand-list.patch
   ];
 
-  # The LZ4 patch updates cmake_minimum_required to 3.12, but only for non-clang builds.
-  # For clang builds (like Darwin), we need to manually update it.
-  # ref. https://github.com/flann-lib/flann/pull/526 not merged yet
-  postPatch = lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.5)"
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_EXAMPLES:BOOL=OFF"
-    "-DBUILD_TESTS:BOOL=OFF"
-    "-DBUILD_MATLAB_BINDINGS:BOOL=OFF"
-    "-DBUILD_PYTHON_BINDINGS:BOOL=${if enablePython then "ON" else "OFF"}"
-  ];
+  cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
+    BUILD_EXAMPLES = false;
+    BUILD_DOC = false;
+    BUILD_TESTS = finalAttrs.finalPackage.doCheck;
+    BUILD_MATLAB_BINDINGS = false;
+    BUILD_PYTHON_BINDINGS = enablePython;
+    BUILD_C_BINDINGS = true;
+    USE_OPENMP = true;
+    USE_MPI = false;
+  };
 
   nativeBuildInputs = [
     cmake
@@ -75,10 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
   ];
 
-  # lz4 unbundling broken for llvm, use internal version
-  propagatedBuildInputs = lib.optional (!stdenv.cc.isClang) lz4;
+  propagatedBuildInputs = [ lz4 ];
 
-  buildInputs = lib.optionals enablePython [ python3 ];
+  buildInputs =
+    lib.optional enablePython python3 ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   meta = {
     homepage = "https://github.com/flann-lib/flann";
diff --git a/pkgs/by-name/fl/flann/pkg-config-lz4-expand-list.patch b/pkgs/by-name/fl/flann/pkg-config-lz4-expand-list.patch
new file mode 100644
index 000000000000..26ae806a71ff
--- /dev/null
+++ b/pkgs/by-name/fl/flann/pkg-config-lz4-expand-list.patch
@@ -0,0 +1,41 @@
+From 25eb56ec78472bd419a121c6905095a793cf8992 Mon Sep 17 00:00:00 2001
+From: Mike Purvis <mpurvis@clearpath.ai>
+Date: Fri, 9 Jul 2021 15:53:06 +0000
+Subject: [PATCH] Use string(JOIN) to avoid semicolons in pc file.
+
+---
+ CMakeLists.txt    | 3 ++-
+ cmake/flann.pc.in | 2 +-
+ 2 files changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f4b94d25..aabf93ac 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.6)
++cmake_minimum_required(VERSION 3.12)
+ 
+ if(COMMAND cmake_policy)
+     cmake_policy(SET CMP0003 NEW)
+@@ -148,7 +148,8 @@ endif(BUILD_CUDA_LIB)
+ 
+ find_package(PkgConfig REQUIRED)
+ pkg_check_modules(LZ4 REQUIRED liblz4)
+ include_directories(${LZ4_INCLUDE_DIRS})
++string(JOIN " " LZ4_STATIC_LDFLAGS_STR ${LZ4_STATIC_LDFLAGS})
+ 
+ #set the C/C++ include path to the "include" directory
+ include_directories(BEFORE ${PROJECT_SOURCE_DIR}/src/cpp)
+diff --git a/cmake/flann.pc.in b/cmake/flann.pc.in
+index 07b8d649..1e7673ac 100644
+--- a/cmake/flann.pc.in
++++ b/cmake/flann.pc.in
+@@ -8,6 +8,6 @@ Name: @PROJECT_NAME@
+ Description: @PKG_DESC@
+ Version: @FLANN_VERSION@
+ Requires: @PKG_EXTERNAL_DEPS@
+-Libs: -L${libdir} @LZ4_STATIC_LDFLAGS@ -lflann -lflann_cpp
++Libs: -L${libdir} @LZ4_STATIC_LDFLAGS_STR@ -lflann -lflann_cpp
+ Cflags: -I${includedir}
+ 
diff --git a/pkgs/by-name/fl/flann/pkg-config-requires.patch b/pkgs/by-name/fl/flann/pkg-config-requires.patch
new file mode 100644
index 000000000000..cf9776119a00
--- /dev/null
+++ b/pkgs/by-name/fl/flann/pkg-config-requires.patch
@@ -0,0 +1,8 @@
+--- a/cmake/CMakeLists.txt	1970-01-01 01:00:01.000000000 +0100
++++ b/cmake/CMakeLists.txt	2023-04-05 13:40:45.031975284 +0200
+@@ -1,4 +1,5 @@
+ set(PKG_DESC "Fast Library for Approximate Nearest Neighbors")
++list(APPEND PKG_EXTERNAL_DEPS liblz4)
+ set(pkg_conf_file ${CMAKE_CURRENT_BINARY_DIR}/flann.pc)
+ configure_file(flann.pc.in ${pkg_conf_file} @ONLY)
+ install(FILES ${pkg_conf_file}
