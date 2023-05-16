From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.vivisect: switch to pythonRelaxDepsHook
Date: Tue, 16 May 2023 08:59:34 +0000
Message-ID: <232191.patch.1db4eb46ba47@nixpkgs.nixlore.dev>
In-Reply-To: <232191@nixpkgs.nixlore.dev>
References: <232191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232191/commits/1db4eb46ba47c2df8eb8436158e13eef565cb2a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vivisect/default.nix       | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/vivisect/default.nix b/pkgs/development/python-modules/vivisect/default.nix
index 6a844ebc0ab5..d8b5a7e9ee86 100644
--- a/pkgs/development/python-modules/vivisect/default.nix
+++ b/pkgs/development/python-modules/vivisect/default.nix
@@ -1,22 +1,17 @@
 { lib
 , buildPythonPackage
-, pythonOlder
+, cxxfilt
 , fetchPypi
-, wrapQtAppsHook
-
-# propagates
+, msgpack
 , pyasn1
 , pyasn1-modules
-, cxxfilt
-, msgpack
 , pycparser
-
-# extras: gui
 , pyqt5
+, pythonRelaxDepsHook
 , pyqtwebengine
-
-# knobs
+, pythonOlder
 , withGui ? false
+, wrapQtAppsHook
 }:
 
 buildPythonPackage rec {
@@ -31,12 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-tAIhsHFds3qwPngfOsR1+xDKgi29ACnvFAYoklRnCAI=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'cxxfilt>=0.2.1,<0.3.0' 'cxxfilt'
-  '';
+  pythonRelaxDeps = [
+    "cxxfilt"
+    "pyasn1"
+    "pyasn1-modules"
+  ];
 
   nativeBuildInputs = [
+    pythonRelaxDepsHook
     wrapQtAppsHook
   ];
 
@@ -65,7 +62,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Pure python disassembler, debugger, emulator, and static analysis framework";
+    description = "Python disassembler, debugger, emulator, and static analysis framework";
     homepage = "https://github.com/vivisect/vivisect";
     changelog = "https://github.com/vivisect/vivisect/blob/v${version}/CHANGELOG.rst";
     license = licenses.asl20;
