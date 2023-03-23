From: "Olivier 'reivilibre" <olivier@librepush.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] BROKEN try to package cadquery
Date: Thu, 23 Mar 2023 14:05:43 +0000
Message-ID: <222734.patch.5d96e7202ccf@nixpkgs.nixlore.dev>
In-Reply-To: <222734@nixpkgs.nixlore.dev>
References: <222734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222734/commits/5d96e7202ccf59a6a201534cbf2085b6b1b43cfa
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../33157_missing_include.patch               |  10 ++
 .../libraries/opencascade-occt/default.nix    |   9 +-
 .../python-modules/cadquery/default.nix       | 142 +++++++++++++++++-
 .../patch_OCP_inheritpythonpath.patch         |  23 +++
 4 files changed, 178 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/opencascade-occt/33157_missing_include.patch
 create mode 100644 pkgs/development/python-modules/cadquery/patch_OCP_inheritpythonpath.patch

diff --git a/pkgs/development/libraries/opencascade-occt/33157_missing_include.patch b/pkgs/development/libraries/opencascade-occt/33157_missing_include.patch
new file mode 100644
index 000000000000..233ef958f672
--- /dev/null
+++ b/pkgs/development/libraries/opencascade-occt/33157_missing_include.patch
@@ -0,0 +1,10 @@
+--- occt-V7_7_0-185d29b/src/ViewerTest/ViewerTest_CmdParser.cxx     2022-11-11 22:19:44.000000000 +0000
++++ occt-V7_7_0-185d29b/src/ViewerTest/ViewerTest_CmdParser.cxx.new 2023-03-22 22:18:45.500057208 +0000
+@@ -21,6 +21,7 @@
+
+ #include <algorithm>
+ #include <iostream>
++#include <limits>
+
+ namespace
+ {
diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 2a8d49d9d134..2f8daaaafb1a 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -3,15 +3,20 @@
 
 stdenv.mkDerivation rec {
   pname = "opencascade-occt";
-  version = "7.6.2";
+  version = "7.7.0";
   commit = "V${builtins.replaceStrings ["."] ["_"] version}";
 
   src = fetchurl {
     name = "occt-${commit}.tar.gz";
     url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
-    sha256 = "sha256-n3KFrN/mN1SVXfuhEUAQ1fJzrCvhiclxfEIouyj9Z18=";
+    sha256 = "sha256-aEWhf+X0CzaFpXG+l+VpZgXeI8x6vxD4pkTSFjcRxv8=";
   };
 
+  patches = [
+    # There's a missing include <limits>: https://tracker.dev.opencascade.org/view.php?id=33157
+    ./33157_missing_include.patch
+  ];
+
   nativeBuildInputs = [ cmake ninja ];
   buildInputs = [ tcl tk libGL libGLU libXext libXmu libXi ]
     ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
diff --git a/pkgs/development/python-modules/cadquery/default.nix b/pkgs/development/python-modules/cadquery/default.nix
index 385a36d46f16..ce0d220d8ab6 100644
--- a/pkgs/development/python-modules/cadquery/default.nix
+++ b/pkgs/development/python-modules/cadquery/default.nix
@@ -6,20 +6,39 @@
 , fetchFromGitHub
 , pyparsing
 , opencascade
+, opencascade-occt
 , stdenv
+, pandas
+, path
+, pybind11
 , python
+, rapidjson
+, click
 , cmake
 , swig
 , smesh
 , freetype
+, jinja2
+, joblib
+, libcxx
 , libGL
 , libGLU
 , libX11
+, logzero
+, llvm
+, clang
+, libclang
 , six
+, toml
+, toposort
+, tqdm
 , pytest
 , makeFontsConf
 , freefont_ttf
+, pybindgen
+, schema
 , Cocoa
+, vtk
 }:
 
 let
@@ -63,16 +82,127 @@ let
     ];
   });
 
+  pywrap = buildPythonPackage rec {
+    pname = "pywrap";
+    version = "0.0.0"; # no version as such
+    src = fetchFromGitHub {
+      owner = "CadQuery";
+      repo = "pywrap";
+      # no versioning. This version is used as a git submodule in OCP.
+      rev = "f3bcde70fd66a2d884fa60a7a9d9f6aa7c3b6e16";
+      sha256 = "QhAvJHV5tFq9bjKOzEpcudZNnmUmNVrJ+BLCZJhO31g=";
+    };
+
+    nativeBuildInputs = [
+    ];
+
+    buildInputs = [
+      clang
+      schema
+      pandas
+      toposort
+      pyparsing
+      path
+      toml
+      tqdm
+      logzero
+      jinja2
+      joblib
+      click
+      pybind11
+    ];
+
+    propagatedBuildInputs = [
+      # TODO needed otherwise you get errors importing logzero
+      clang
+      schema
+      pandas
+      toposort
+      pyparsing
+      path
+      toml
+      tqdm
+      logzero
+      jinja2
+      joblib
+      click
+      pybind11
+    ];
+  };
+
+  # TODO Can't build this!
+
+  # TODO ? https://github.com/NixOS/nixpkgs/issues/84552
+  # [W 230322 23:33:30 translation_unit:48] ./opencascade/Standard_Std.hxx:20:10: fatal error: 'type_traits' file not found
+  # and
+# /build/source/OCP/AIS.cpp:2223:181: error: no matches converting function 'Append' to type 'void (class AIS_ManipulatorObjectSequence::*)(const int&)'
+#  2223 |              (void (AIS_ManipulatorObjectSequence::*)( const int &  ) ) static_cast<void (AIS_ManipulatorObjectSequence::*)( const int &  ) >(&AIS_ManipulatorObjectSequence::Append),
+#       |                                                                                                                                                                                     ^
+# In file included from /nix/store/8pwvarkinzvvq8lf3fayklh5hsmj62vm-opencascade-occt-7.7.0/include/opencascade/NCollection_HSequence.hxx:19,
+#                  from /nix/store/8pwvarkinzvvq8lf3fayklh5hsmj62vm-opencascade-occt-7.7.0/include/opencascade/AIS_Manipulator.hxx:26,
+#                  from /build/source/OCP/AIS.cpp:396:
+
+
+  ocp = toPythonModule (stdenv.mkDerivation rec {
+    pname = "OCP";
+    # giving up on this version for now: the new version has CMake improvements
+#     version = "7.6.3.0";
+#
+#     src = fetchFromGitHub {
+#       owner = "CadQuery";
+#       repo = "OCP";
+#       rev = version;
+#       sha256 = "sha256-43gM7vpVbSrStG1Fg36IKWgZvTIWgqd0C6vfm5iwQ4w=";
+#     };
+    version = "7.7.0.0";
+
+    src = fetchFromGitHub {
+      owner = "CadQuery";
+      repo = "OCP";
+      rev = "690c394abf32617f0c044159ad8a89480d40b240";
+      sha256 = "y4lq0tUY+t6gL2DgQq28uD8a1Cvj7dTUzyoyWAA4J4g=";
+    };
+    patches = [ ./patch_OCP_inheritpythonpath.patch ];
+
+    nativeBuildInputs = [
+      cmake
+
+    ];
+
+    buildInputs = [
+      llvm
+      vtk
+      python
+      pybindgen
+      rapidjson
+      clang
+      libclang
+      opencascade
+      opencascade-occt
+      #pywrap
+    ];
+
+    propagatedBuildInputs = [
+      pywrap
+      libcxx
+    ];
+
+    cmakeFlags = [
+      #"-DPYTHONPATH=$PYTHONPATH"
+      #"-DCXX_INCLUDES='-i ${libcxx}'"
+    ];
+  });
+
 in
   buildPythonPackage rec {
     pname = "cadquery";
-    version = "2.0";
+    version = "2.2.0";
 
     src = fetchFromGitHub {
       owner = "CadQuery";
       repo = pname;
       rev = version;
-      sha256 = "1n63b6cjjrdwdfmwq0zx1xabjnhndk9mgfkm4w7z9ardcfpvg84l";
+      sha256 = "KzwPD+bhCHFiLVAVLn9cLsVke/N3PTh7d2pAzuPeHKI=";
     };
 
     buildInputs = [
@@ -81,7 +211,7 @@ in
 
     propagatedBuildInputs = [
       pyparsing
-      pythonocc-core-cadquery
+      ocp
     ];
 
     FONTCONFIG_FILE = makeFontsConf {
@@ -92,7 +222,7 @@ in
       pytest
     ];
 
-    disabled = pythonOlder "3.6" || pythonAtLeast "3.8";
+    disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
 
     meta = with lib; {
       description = "Parametric scripting language for creating and traversing CAD models";
@@ -100,4 +230,8 @@ in
       license = licenses.asl20;
       maintainers = with maintainers; [ costrouc marcus7070 ];
     };
+
+    passthru = {
+      inherit ocp pywrap;
+    };
   }
diff --git a/pkgs/development/python-modules/cadquery/patch_OCP_inheritpythonpath.patch b/pkgs/development/python-modules/cadquery/patch_OCP_inheritpythonpath.patch
new file mode 100644
index 000000000000..e37ec54b100e
--- /dev/null
+++ b/pkgs/development/python-modules/cadquery/patch_OCP_inheritpythonpath.patch
@@ -0,0 +1,23 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 11a9a4e3..e38fb92c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -25,7 +25,8 @@ else()
+     set(PLATFORM Linux)
+ endif()
+
+-set(ENV{PYTHONPATH} ${CMAKE_SOURCE_DIR}/pywrap )
++# breaks nixpkgs build
++#set(ENV{PYTHONPATH} ${CMAKE_SOURCE_DIR}/pywrap )
+
+ if( NOT EXISTS ${CMAKE_SOURCE_DIR}/OCP )
+     message( STATUS "Running pywrap")
+@@ -37,7 +38,7 @@ if( NOT EXISTS ${CMAKE_SOURCE_DIR}/OCP )
+             -l ${LIBCLANG_PATH}
+             -i ${CLANG_INCLUDE_DIRS}/
+             -i ${VTK_INCLUDE_DIR}/
+-            -i ${CLANG_INSTALL_PREFIX}/lib/clang/${LLVM_VERSION}/include/
++#            -i ${CLANG_INSTALL_PREFIX}/lib/clang/${LLVM_VERSION}/include/
+             ${CXX_INCLUDES}
+             all ocp.toml ${PLATFORM}
+         WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
