From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.enaml: add pegen
Date: Thu, 13 Apr 2023 06:40:15 +0000
Message-ID: <225972.patch.e34a17ca0a52@nixpkgs.nixlore.dev>
In-Reply-To: <225972@nixpkgs.nixlore.dev>
References: <225972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225972/commits/e34a17ca0a5295b5448882c6ec28130c7c24a544
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update ordering
---
 .../python-modules/enaml/default.nix          | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
index 9bf3fe1b56a5..cdbe4ab05912 100644
--- a/pkgs/development/python-modules/enaml/default.nix
+++ b/pkgs/development/python-modules/enaml/default.nix
@@ -1,14 +1,15 @@
 { lib
+, atom
 , buildPythonPackage
+, bytecode
+, cppy
 , fetchFromGitHub
-, setuptools-scm
-, atom
-, ply
 , kiwisolver
+, pegen
+, ply
 , qtpy
+, setuptools-scm
 , sip_4
-, cppy
-, bytecode
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,24 @@ buildPythonPackage rec {
     hash = "sha256-0W5FWGS4vu5+O6/C4El60QDsRNj+P4xGQ62NdkfJd5I=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    atom
+    bytecode
+    cppy
+    kiwisolver
+    pegen
+    ply
+    qtpy
+    sip_4
+  ];
+
+
   # qt bindings cannot be found during tests
   doCheck = false;
 
@@ -40,18 +59,6 @@ buildPythonPackage rec {
     "enaml.workbench"
   ];
 
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [
-    atom
-    ply
-    kiwisolver
-    qtpy
-    sip_4
-    cppy
-    bytecode
-  ];
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
-
   meta = with lib; {
     description = "Declarative User Interfaces for Python";
     homepage = "https://github.com/nucleic/enaml";
