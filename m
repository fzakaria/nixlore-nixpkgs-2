From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: unvendor some of the dependencies, fix on darwin
Date: Tue, 16 Aug 2022 19:01:19 +0000
Message-ID: <187016.patch.02217b08aa3f@nixpkgs.nixlore.dev>
In-Reply-To: <187016@nixpkgs.nixlore.dev>
References: <187016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187016/commits/02217b08aa3fcf370ea351831721652939ff45cb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix | 83 +++++++++++++++-------
 pkgs/top-level/all-packages.nix            | 22 ++----
 2 files changed, 62 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 467abeead3e3..a80af1676e65 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -1,11 +1,12 @@
 { majorVersion, minorVersion, sourceSha256, patchesToFetch ? [] }:
-{ stdenv, lib, fetchurl, cmake, libGLU, libGL, libX11, xorgproto, libXt, libpng, libtiff
+{ stdenv, lib, fetchurl, cmake
+, double-conversion, eigen, expat, gl2ps, glew, fmt_8, freetype, jsoncpp, hdf5, libpng, libtheora, libtiff, libxml2, lz4, libogg, netcdf, proj_7, pugixml, sqlite, utf8cpp
+, libGLU, libGL, libX11, xorgproto, libXt
 , fetchpatch
-, enableQt ? false, qtbase, qtx11extras, qttools, qtdeclarative, qtEnv
+, enableQt ? false, qtbase, qtx11extras, qttools
 , enablePython ? false, pythonInterpreter ? throw "vtk: Python support requested, but no python interpreter was given."
 # Darwin support
-, Cocoa, CoreServices, DiskArbitration, IOKit, CFNetwork, Security, GLUT, OpenGL
-, ApplicationServices, CoreText, IOSurface, ImageIO, xpc, libobjc
+, Cocoa, OpenGL
 }:
 
 let
@@ -24,10 +25,28 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ libpng libtiff ]
-    ++ optionals enableQt (if lib.versionOlder majorVersion "9"
-                           then [ qtbase qtx11extras qttools ]
-                           else  [ (qtEnv "qvtk-qt-env" [ qtx11extras qttools qtdeclarative ]) ])
+  buildInputs = [
+    double-conversion
+    eigen
+    expat
+    gl2ps
+    glew
+    fmt_8
+    freetype
+    jsoncpp
+    hdf5
+    libpng
+    libtheora
+    libtiff
+    libxml2
+    lz4
+    libogg
+    netcdf
+    proj_7
+    pugixml
+    sqlite
+    utf8cpp
+  ] ++ optionals enableQt [ qtbase qtx11extras qttools ]
     ++ optionals stdenv.isLinux [
       libGLU
       libGL
@@ -35,23 +54,10 @@ in stdenv.mkDerivation rec {
       xorgproto
       libXt
     ] ++ optionals stdenv.isDarwin [
-      xpc
       Cocoa
-      CoreServices
-      DiskArbitration
-      IOKit
-      CFNetwork
-      Security
-      ApplicationServices
-      CoreText
-      IOSurface
-      ImageIO
-      OpenGL
-      GLUT
     ] ++ optional enablePython [
       pythonInterpreter
     ];
-  propagatedBuildInputs = optionals stdenv.isDarwin [ libobjc ];
 
   patches = map fetchpatch patchesToFetch;
 
@@ -65,13 +71,28 @@ in stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCMAKE_C_FLAGS=-fPIC"
     "-DCMAKE_CXX_FLAGS=-fPIC"
-    "-D${if lib.versionOlder version "9.0" then "VTK_USE_SYSTEM_PNG" else "VTK_MODULE_USE_EXTERNAL_vtkpng"}=ON"
-    "-D${if lib.versionOlder version "9.0" then "VTK_USE_SYSTEM_TIFF" else "VTK_MODULE_USE_EXTERNAL_vtktiff"}=1"
+    "-D${if lib.versionOlder version "9.0" then "VTK_USE_SYSTEM_LIBRARIES" else "VTK_USE_EXTERNAL"}=ON"
+    "-D${if lib.versionOlder version "9.0" then "VTK_USE_SYSTEM_PEGTL" else "VTK_MODULE_USE_EXTERNAL_VTK_pegtl"}=OFF" # not packaged in nixpkgs
+    "-D${if lib.versionOlder version "9.0" then "VTK_USE_SYSTEM_LIBHARU" else "VTK_MODULE_USE_EXTERNAL_VTK_libharu"}=OFF" # requires patches
     "-DOPENGL_INCLUDE_DIR=${libGL}/include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DVTK_VERSIONED_INSTALL=OFF"
+    "-DVTK_MODULE_USE_EXTERNAL_VTK_exprtk=OFF"
+    "-DVTK_MODULE_USE_EXTERNAL_VTK_cgns=OFF"
+    "-DVTK_MODULE_USE_EXTERNAL_VTK_ioss=OFF"
+  ] ++ optionals (lib.versionOlder version "8.0") [
+    "-DVTK_USE_SYSTEM_LIBPROJ4=OFF" # an older version
+    "-DVTK_USE_SYSTEM_NETCDF=OFF" # fails to detect
+    "-DVTK_USE_SYSTEM_HDF5=OFF" # needs a different version
+    "-DVTK_USE_SYSTEM_GL2PS=OFF" # needs an older version
+  ] ++ optionals (lib.versionOlder version "9.0") [
+    "-DVTK_USE_SYSTEM_LIBPROJ=OFF" # buggy include paths
+    "-DVTK_USE_SYSTEM_PUGIXML=OFF" # fails to detect
+    "-DVTK_USE_SYSTEM_OGG=OFF" # undefined symbols during linking
+    "-DVTK_USE_SYSTEM_THEORA=OFF" # undefined symbols during linking
+    "-DVTK_USE_SYSTEM_JSONCPP=OFF" # undefined symbols during linking
   ] ++ optionals enableQt [
     "-D${if lib.versionOlder version "9.0" then "VTK_Group_Qt:BOOL=ON" else "VTK_GROUP_ENABLE_Qt:STRING=YES"}"
   ] ++ optionals (enableQt && lib.versionOlder version "8.0") [
@@ -83,19 +104,29 @@ in stdenv.mkDerivation rec {
       "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
     ];
 
-  postPatch = optionalString stdenv.isDarwin ''
+  postPatch = lib.optionalString (lib.versionOlder version "9.0")
+  # https://gitlab.kitware.com/vtk/vtk/-/issues/18033
+  ''
+    sed -i Rendering/FreeType/vtkFreeTypeTools.cxx -e '1i#define FT_CALLBACK_DEF( x )  static  x'
+    sed -i Rendering/FreeTypeFontConfig/vtkFontConfigFreeTypeTools.cxx -e '1i#define FT_CALLBACK_DEF( x )  static  x'
+  '' + optionalString stdenv.isDarwin ''
     sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
     sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
     sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
   '';
 
+  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.isDarwin && lib.versionOlder version "9.0") [
+    # duplicate symbol '_exodus_unused_symbol_dummy_1' in:
+    #     CMakeFiles/vtkexodusII.dir/src/ex_create_par.c.o
+    #     CMakeFiles/vtkexodusII.dir/src/ex_open_par.c.o
+    "-fcommon"
+  ];
+
   meta = with lib; {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = "https://www.vtk.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ knedlsepp tfmoraes lheckemann ];
     platforms = with platforms; unix;
-    # /nix/store/xxxxxxx-apple-framework-Security/Library/Frameworks/Security.framework/Headers/Authorization.h:192:7: error: variably modified 'bytes' at file scope
-    broken = stdenv.isDarwin && (lib.versions.major majorVersion == "7" || lib.versions.major majorVersion == "8");
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19bffe765ab5..43e8625ea49e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21667,30 +21667,18 @@ with pkgs;
   vte_290 = callPackage ../development/libraries/vte/2.90.nix { };
 
   vtk_7 = libsForQt515.callPackage ../development/libraries/vtk/7.x.nix {
-    stdenv = gcc9Stdenv;
-    inherit (darwin) libobjc;
-    inherit (darwin.apple_sdk.libs) xpc;
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
-                                          IOKit CFNetwork Security ApplicationServices
-                                          CoreText IOSurface ImageIO OpenGL GLUT;
+    stdenv = if stdenv.cc.isGNU then gcc9Stdenv else stdenv;
+    inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };
   vtk_8 = libsForQt515.callPackage ../development/libraries/vtk/8.x.nix {
-    stdenv = gcc9Stdenv;
-    inherit (darwin) libobjc;
-    inherit (darwin.apple_sdk.libs) xpc;
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
-                                          IOKit CFNetwork Security ApplicationServices
-                                          CoreText IOSurface ImageIO OpenGL GLUT;
+    stdenv = if stdenv.cc.isGNU then gcc9Stdenv else stdenv;
+    inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };
 
   vtk_8_withQt5 = vtk_8.override { enableQt = true; };
 
   vtk_9 = libsForQt515.callPackage ../development/libraries/vtk/9.x.nix {
-    inherit (darwin) libobjc;
-    inherit (darwin.apple_sdk.libs) xpc;
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
-                                          IOKit CFNetwork Security ApplicationServices
-                                          CoreText IOSurface ImageIO OpenGL GLUT;
+    inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };
 
   vtk_9_withQt5 = vtk_9.override { enableQt = true; };
