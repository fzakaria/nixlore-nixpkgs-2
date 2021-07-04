From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] appleseed: 2.0.5-beta -> unstable-2021-03-27
Date: Sun, 04 Jul 2021 15:37:28 +0000
Message-ID: <129248.patch.35dc0faa4fe4@nixpkgs.nixlore.dev>
In-Reply-To: <129248@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248/commits/35dc0faa4fe46a261c6b91ac9c057ee13907e750
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/appleseed/default.nix | 83 ++++++++---------------
 pkgs/top-level/all-packages.nix           |  6 +-
 2 files changed, 35 insertions(+), 54 deletions(-)

diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
index 1436aacad099..f4d0395d03ad 100644
--- a/pkgs/tools/graphics/appleseed/default.nix
+++ b/pkgs/tools/graphics/appleseed/default.nix
@@ -1,51 +1,47 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost165, pkg-config, guile,
-eigen, libpng, python, libGLU, qt4, openexr, openimageio,
-opencolorio_1, xercesc, ilmbase, osl, seexpr, makeWrapper
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, boost, pkg-config,
+eigen, libpng, python, openexr, openimageio2,
+opencolorio_1, xercesc, osl, makeWrapper, lz4
 }:
 
-let boost_static = boost165.override {
-  enableStatic = true;
-  enablePython = true;
-};
-in stdenv.mkDerivation rec {
-
+mkDerivation rec {
   pname = "appleseed";
-  version = "2.0.5-beta";
+  version = "unstable-2021-03-27";
 
   src = fetchFromGitHub {
     owner  = "appleseedhq";
     repo   = "appleseed";
-    rev    = version;
-    sha256 = "1sq9s0rzjksdn8ayp1g17gdqhp7fqks8v1ddd3i5rsl96b04fqx5";
+    rev    = "1ba62025b5db722e179a2219d8d366c34bfaa342";
+    sha256 = "18d78rgcgbb32yprnbfrawyzq2lv0hj0m3fh5ss01gc8km5282bp";
   };
-  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
+
+  nativeBuildInputs = [
+    cmake pkg-config makeWrapper
+  ];
   buildInputs = [
-    boost_static guile eigen libpng python
-    libGLU qt4 openexr openimageio opencolorio_1 xercesc
-    osl seexpr
+    boost eigen libpng python openexr openimageio2 opencolorio_1
+    xercesc osl lz4
   ];
 
-  NIX_CFLAGS_COMPILE = toString [
-    "-I${openexr.dev}/include/OpenEXR"
-    "-I${ilmbase.dev}/include/OpenEXR"
-    "-I${openimageio.dev}/include/OpenImageIO"
-
-    "-Wno-unused-but-set-variable"
-    "-Wno-error=class-memaccess"
-    "-Wno-error=maybe-uninitialized"
-    "-Wno-error=catch-value"
-    "-Wno-error=stringop-truncation"
+  patches = [
+    # Support OSL compiler >= 1.11.8
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/appleseedhq/appleseed/pull/2900.patch";
+      sha256 = "sha256-vAEbjBSuCryR7S5QrUzZfzK1K/wDuuc9qq8AVjQg7qU=";
+    })
   ];
 
+  postPatch = ''
+    # required for openimageio2
+    substituteInPlace CMakeLists.txt \
+      --replace 'CMAKE_CXX_STANDARD 11' 'CMAKE_CXX_STANDARD 14'
+  '';
+
   cmakeFlags = [
-      "-DUSE_EXTERNAL_XERCES=ON" "-DUSE_EXTERNAL_OCIO=ON" "-DUSE_EXTERNAL_OIIO=ON"
-      "-DUSE_EXTERNAL_OSL=ON" "-DWITH_CLI=ON" "-DWITH_STUDIO=ON" "-DWITH_TOOLS=ON"
-      "-DUSE_EXTERNAL_PNG=ON" "-DUSE_EXTERNAL_ZLIB=ON"
-      "-DUSE_EXTERNAL_EXR=ON" "-DUSE_EXTERNAL_SEEXPR=ON"
-      "-DWITH_PYTHON=ON"
-      "-DWITH_DISNEY_MATERIAL=ON"
-      "-DUSE_SSE=ON"
-      "-DUSE_SSE42=ON"
+    "-DINSTALL_TESTS=OFF"
+    "-DWITH_BENCH=OFF" # installation fails
+    "-DUSE_SSE=ON"
+    "-DUSE_SSE42=ON"
+    "-DUSE_STATIC_BOOST=OFF"
   ];
 
   meta = with lib; {
@@ -62,22 +58,3 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/bin/appleseed.studio --set PYTHONHOME ${python}
   '';
 }
-
-# TODO: Is the below problematic?
-
-# CMake Warning (dev) at /nix/store/dsyw2zla2h3ld2p0jj4cv0j3wal1bp3h-cmake-3.11.2/share/cmake-3.11/Modules/FindOpenGL.cmake:270 (message):
-#  Policy CMP0072 is not set: FindOpenGL prefers GLVND by default when
-#  available.  Run "cmake --help-policy CMP0072" for policy details.  Use the
-#  cmake_policy command to set the policy and suppress this warning.
-#
-#  FindOpenGL found both a legacy GL library:
-#
-#    OPENGL_gl_LIBRARY: /nix/store/yxrgmcz2xlgn113wz978a91qbsy4rc8g-libGL-1.0.0/lib/libGL.so
-#
-#  and GLVND libraries for OpenGL and GLX:
-#
-#    OPENGL_opengl_LIBRARY: /nix/store/yxrgmcz2xlgn113wz978a91qbsy4rc8g-libGL-1.0.0/lib/libOpenGL.so
-#    OPENGL_glx_LIBRARY: /nix/store/yxrgmcz2xlgn113wz978a91qbsy4rc8g-libGL-1.0.0/lib/libGLX.so
-#
-#  OpenGL_GL_PREFERENCE has not been set to "GLVND" or "LEGACY", so for
-#  compatibility with CMake 3.10 and below the legacy GL library will be used.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71825ced21b5..717a2823d787 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3340,7 +3340,11 @@ in
 
   apparix = callPackage ../tools/misc/apparix { };
 
-  appleseed = callPackage ../tools/graphics/appleseed { };
+  appleseed = libsForQt5.callPackage ../tools/graphics/appleseed {
+    boost = boost16x.override {
+      enablePython = true;
+    };
+  };
 
   apple-music-electron = callPackage ../applications/audio/apple-music-electron { };
 
