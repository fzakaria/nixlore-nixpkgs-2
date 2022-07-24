From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencolorio: 2.0.2 -> 2.1.2
Date: Sun, 24 Jul 2022 12:43:44 +0000
Message-ID: <182695.patch.b918853ade2d@nixpkgs.nixlore.dev>
In-Reply-To: <182695@nixpkgs.nixlore.dev>
References: <182695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182695/commits/b918853ade2da1bc10e4818afdeef45aff5702a6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/opencolorio/default.nix         | 59 ++++++++++++-------
 1 file changed, 37 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index a660008841a3..f4578dcb78b8 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -1,40 +1,55 @@
-{
-  stdenv, lib, fetchFromGitHub,
-  cmake, expat, libyamlcpp, ilmbase, pystring, # Base dependencies
-
-  glew, freeglut, # Only required on Linux
-  Carbon, GLUT, Cocoa, # Only required on Darwin
-
-  pythonBindings ? true, # Python bindings
-  python3Packages,
-
-  buildApps ? true, # Utility applications
-  lcms2, openimageio2, openexr,
-}:
-
-with lib;
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, expat
+, libyamlcpp
+, ilmbase
+, pystring
+, imath
+# Only required on Linux
+, glew
+, freeglut
+# Only required on Darwin
+, Carbon
+, GLUT
+, Cocoa
+# Python bindings
+, pythonBindings ? true # Python bindings
+, python3Packages
+# Build apps
+, buildApps ? true # Utility applications
+, lcms2
+, openimageio2
+, openexr }:
 
 stdenv.mkDerivation rec {
   pname = "opencolorio";
-  version = "2.0.2";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenColorIO";
     rev = "v${version}";
-    sha256 = "sha256-Yr7yypXxf3ZvQVsDxVuKTN/DGPaLkIWli26RRoEDMdA=";
+    sha256 = "sha256-e1PpWjjfSjtgN9Rs/+lsA45Z9S4y4T6nqrJ02DZ4vjs=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ expat libyamlcpp ilmbase pystring ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ glew freeglut ]
+  buildInputs = [
+    expat
+    libyamlcpp
+    ilmbase
+    pystring
+    imath
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ glew freeglut ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon GLUT Cocoa ]
     ++ lib.optionals pythonBindings [ python3Packages.python python3Packages.pybind11 ]
     ++ lib.optionals buildApps [ lcms2 openimageio2 openexr ];
 
-    cmakeFlags = [ "-DOCIO_INSTALL_EXT_PACKAGES=NONE" ]
-    ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
-    ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
+    cmakeFlags = [
+      "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
+    ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
+      ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
 
   # TODO Investigate this: Python and GPU tests fail to load libOpenColorIO.so.2.0
   # doCheck = true;
