From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appleseed: 2.0.5-beta -> 2.1.0-beta
Date: Sun, 24 Jul 2022 12:07:07 +0000
Message-ID: <182690.patch.1b1757b045b1@nixpkgs.nixlore.dev>
In-Reply-To: <182690@nixpkgs.nixlore.dev>
References: <182690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182690/commits/1b1757b045b13dfa3753f76fe61c623772a4ddfc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/appleseed/default.nix | 143 ++++++++++++++--------
 pkgs/top-level/all-packages.nix           |   4 +-
 2 files changed, 93 insertions(+), 54 deletions(-)

diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
index efa46b3b608a..d09f25184131 100644
--- a/pkgs/tools/graphics/appleseed/default.nix
+++ b/pkgs/tools/graphics/appleseed/default.nix
@@ -1,84 +1,121 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost165, pkg-config, guile,
-eigen, libpng, python3, libGLU, qt4, openexr, openimageio,
-opencolorio_1, xercesc, ilmbase, osl, seexpr, makeWrapper
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, pkg-config
+, guile
+, eigen
+, libpng
+, python2
+, libGLU
+, qtbase
+, openexr
+, openimageio2
+, opencolorio
+, xercesc
+, ilmbase
+, osl
+, lz4
+, seexpr
+, wrapQtAppsHook
+, fetchpatch
 }:
 
-let boost_static = boost165.override {
-  enableStatic = true;
-  enablePython = true;
-  python = python3;
-};
+let
+
+  boost_static = boost.override {
+    enableStatic = true;
+    enablePython = true;
+    python = python2;
+  };
+
 in stdenv.mkDerivation rec {
 
   pname = "appleseed";
-  version = "2.0.5-beta";
+  version = "2.1.0-beta";
 
   src = fetchFromGitHub {
-    owner  = "appleseedhq";
-    repo   = "appleseed";
-    rev    = version;
-    sha256 = "1sq9s0rzjksdn8ayp1g17gdqhp7fqks8v1ddd3i5rsl96b04fqx5";
+    owner = "appleseedhq";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-haPHP6aNelXgP4No385I4FlND1L9TLbFOSYYzvzJYkA=";
   };
-  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
+
+  patches = [
+    # Fix compilation against OSL 1.11.X
+    # https://github.com/appleseedhq/appleseed/issues/2892
+    (fetchpatch {
+      url = "https://github.com/appleseedhq/appleseed/commit/92b553fb15108177aec9a518712da88afa5ed7ad.patch";
+      sha256 = "sha256-vAEbjBSuCryR7S5QrUzZfzK1K/wDuuc9qq8AVjQg7qU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
   buildInputs = [
-    boost_static guile eigen libpng python3
-    libGLU qt4 openexr openimageio opencolorio_1 xercesc
-    osl seexpr
+    boost_static
+    eigen
+    guile
+    libGLU
+    libpng
+    lz4
+    opencolorio
+    openexr
+    openimageio2
+    osl
+    python2
+    qtbase
+    seexpr
+    xercesc
   ];
 
   NIX_CFLAGS_COMPILE = toString [
     "-I${openexr.dev}/include/OpenEXR"
     "-I${ilmbase.dev}/include/OpenEXR"
-    "-I${openimageio.dev}/include/OpenImageIO"
+    "-I${openimageio2.dev}/include/OpenImageIO"
 
     "-Wno-unused-but-set-variable"
     "-Wno-error=class-memaccess"
     "-Wno-error=maybe-uninitialized"
     "-Wno-error=catch-value"
     "-Wno-error=stringop-truncation"
+    "-Wno-error=array-bounds"
   ];
 
   cmakeFlags = [
-      "-DUSE_EXTERNAL_XERCES=ON" "-DUSE_EXTERNAL_OCIO=ON" "-DUSE_EXTERNAL_OIIO=ON"
-      "-DUSE_EXTERNAL_OSL=ON" "-DWITH_CLI=ON" "-DWITH_STUDIO=ON" "-DWITH_TOOLS=ON"
-      "-DUSE_EXTERNAL_PNG=ON" "-DUSE_EXTERNAL_ZLIB=ON"
-      "-DUSE_EXTERNAL_EXR=ON" "-DUSE_EXTERNAL_SEEXPR=ON"
-      "-DWITH_PYTHON=ON"
-      "-DWITH_DISNEY_MATERIAL=ON"
-      "-DUSE_SSE=ON"
-      "-DUSE_SSE42=ON"
+    "-DUSE_EXTERNAL_XERCES=ON"
+    "-DUSE_EXTERNAL_OCIO=ON"
+    "-DUSE_EXTERNAL_OIIO=ON"
+    "-DUSE_EXTERNAL_OSL=ON"
+    "-DWITH_CLI=ON"
+    "-DWITH_STUDIO=ON"
+    "-DWITH_TOOLS=ON"
+    "-DUSE_EXTERNAL_PNG=ON"
+    "-DUSE_EXTERNAL_ZLIB=ON"
+    "-DUSE_EXTERNAL_EXR=ON"
+    "-DUSE_EXTERNAL_SEEXPR=ON"
+    "-DWITH_PYTHON=ON"
+    "-DWITH_DISNEY_MATERIAL=ON"
+    "-DUSE_SSE=ON"
+    "-DUSE_SSE42=ON"
   ];
 
+  # Work around a bug in the CMake build:
+  postInstall = ''
+    chmod a+x $out/bin/*
+    wrapProgram $out/bin/appleseed.studio --set PYTHONHOME ${python2}
+  '';
+
   meta = with lib; {
     description = "Open source, physically-based global illumination rendering engine";
-    homepage = "https://appleseedhq.net/";
-    maintainers = with maintainers; [ hodapp ];
+    homepage = "https://appleseedhq.net";
     license = licenses.mit;
+    maintainers = with maintainers; [ hodapp ];
     platforms = platforms.linux;
   };
-
-  # Work around a bug in the CMake build:
-  postInstall = ''
-    chmod a+x $out/bin/*
-    wrapProgram $out/bin/appleseed.studio --set PYTHONHOME ${python3}
-  '';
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
index 7d628281f78e..d6b38479899d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4738,7 +4738,9 @@ with pkgs;
 
   apparix = callPackage ../tools/misc/apparix { };
 
-  appleseed = callPackage ../tools/graphics/appleseed { };
+  appleseed = libsForQt5.callPackage ../tools/graphics/appleseed {
+    boost = boost170;
+  };
 
   apple-music-electron = callPackage ../applications/audio/apple-music-electron { };
 
