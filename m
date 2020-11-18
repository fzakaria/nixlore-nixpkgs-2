From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Wed, 18 Nov 2020 20:32:35 +0000
Message-ID: <104205.patch.f1280576e82a@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205/commits/f1280576e82a1f613e09c60a4feec225feb0d4f4
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.com/lulzbot3d/cura-le/cura-lulzbot/-/issues/72
---
 pkgs/applications/misc/cura/lulzbot/default.nix | 14 +++++++-------
 pkgs/applications/misc/cura/lulzbot/uranium.nix |  8 ++++----
 pkgs/top-level/python-packages.nix              |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/cura/lulzbot/default.nix b/pkgs/applications/misc/cura/lulzbot/default.nix
index 229966561c6d..dc78a099ae0b 100644
--- a/pkgs/applications/misc/cura/lulzbot/default.nix
+++ b/pkgs/applications/misc/cura/lulzbot/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkDerivation, wrapQtAppsHook, callPackage, fetchgit, cmake, jq, python3, qtbase, qtquickcontrols2 }:
+{ lib, mkDerivation, wrapQtAppsHook, callPackage, fetchgit, cmake, jq, python36, qtbase, qtquickcontrols2 }:
 
 let
   # admittedly, we're using (printer firmware) blobs when we could compile them ourselves.
@@ -10,19 +10,19 @@ let
   };
 
   libarcusLulzbot = callPackage ./libarcus.nix {
-    inherit (python3.pkgs) buildPythonPackage sip pythonOlder;
+    inherit (python36.pkgs) buildPythonPackage sip pythonOlder;
   };
   libsavitarLulzbot = callPackage ./libsavitar.nix {
-    inherit (python3.pkgs) buildPythonPackage sip pythonOlder;
+    inherit (python36.pkgs) buildPythonPackage sip pythonOlder;
   };
 
-  inherit (python3.pkgs) buildPythonPackage pyqt5 numpy scipy shapely pythonOlder;
+  inherit (python36.pkgs) buildPythonPackage pyqt5 numpy scipy_1_4 shapely pythonOlder;
   curaengine = callPackage ./curaengine.nix {
     inherit libarcusLulzbot;
   };
   uraniumLulzbot = callPackage ./uranium.nix {
     inherit callPackage libarcusLulzbot;
-    inherit (python3.pkgs) buildPythonPackage pyqt5 numpy scipy shapely pythonOlder;
+    inherit (python36.pkgs) buildPythonPackage pyqt5 numpy scipy_1_4 shapely pythonOlder;
   };
 in
 mkDerivation rec {
@@ -37,8 +37,8 @@ mkDerivation rec {
 
   buildInputs = [ qtbase qtquickcontrols2 ];
   # numpy-stl temporarily disabled due to https://code.alephobjects.com/T8415
-  propagatedBuildInputs = with python3.pkgs; [ pyserial requests zeroconf ] ++ [ libsavitarLulzbot uraniumLulzbot libarcusLulzbot ]; # numpy-stl
-  nativeBuildInputs = [ cmake python3.pkgs.wrapPython ];
+  propagatedBuildInputs = with python36.pkgs; [ pyserial requests zeroconf ] ++ [ libsavitarLulzbot uraniumLulzbot libarcusLulzbot ]; # numpy-stl
+  nativeBuildInputs = [ cmake python36.pkgs.wrapPython ];
 
   cmakeFlags = [
     "-DURANIUM_DIR=${uraniumLulzbot.src}"
diff --git a/pkgs/applications/misc/cura/lulzbot/uranium.nix b/pkgs/applications/misc/cura/lulzbot/uranium.nix
index 01166092b2b5..e8e9a7ed7987 100644
--- a/pkgs/applications/misc/cura/lulzbot/uranium.nix
+++ b/pkgs/applications/misc/cura/lulzbot/uranium.nix
@@ -1,5 +1,5 @@
-{ lib, callPackage, fetchurl, fetchgit, buildPythonPackage, fetchFromGitHub, python, cmake
-, pyqt5, numpy, scipy, shapely, libarcusLulzbot, doxygen, gettext, pythonOlder }:
+{ lib, callPackage, fetchurl, fetchgit, buildPythonPackage, fetchFromGitHub, python36, cmake
+, pyqt5, numpy, scipy_1_4, shapely, libarcusLulzbot, doxygen, gettext, pythonOlder }:
 
 buildPythonPackage {
   version = "3.6.21";
@@ -15,8 +15,8 @@ buildPythonPackage {
 
   disabled = pythonOlder "3.5.0";
 
-  buildInputs = [ python gettext ];
-  propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcusLulzbot ];
+  buildInputs = [ python36 gettext ];
+  propagatedBuildInputs = [ pyqt5 numpy scipy_1_4 shapely libarcusLulzbot ];
   nativeBuildInputs = [ cmake doxygen ];
 
   postPatch = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a4c9cb5647d..fbe253c7cedc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4716,7 +4716,7 @@ in {
 
   numpydoc = callPackage ../development/python-modules/numpydoc { };
 
-  numpy = if pythonOlder "3.5" then
+  numpy = if pythonOlder "3.7" then
     callPackage ../development/python-modules/numpy/1.16.nix { }
   else
     callPackage ../development/python-modules/numpy { };
