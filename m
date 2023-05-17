From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python310Packages.tomli: boostrap package
Date: Wed, 17 May 2023 15:42:49 +0000
Message-ID: <232451.patch.78ee28c7c666@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/78ee28c7c666049a283d05479c133df53f0b19cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tomli/default.nix          | 42 +++++++++++++++----
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tomli/default.nix b/pkgs/development/python-modules/tomli/default.nix
index 8f96a82ad6b8..5cbeec7ab621 100644
--- a/pkgs/development/python-modules/tomli/default.nix
+++ b/pkgs/development/python-modules/tomli/default.nix
@@ -1,13 +1,18 @@
 { lib
 , buildPythonPackage
-, callPackage
 , fetchFromGitHub
+
+# bootstrap
 , flit-core
+, installer
+, python
+
+# tests
 , unittestCheckHook
 
-  # important downstream dependencies
-, flit
+ # important downstream dependencies
 , black
+, flit
 , mypy
 , setuptools-scm
 }:
@@ -15,20 +20,39 @@
 buildPythonPackage rec {
   pname = "tomli";
   version = "2.0.1";
-  format = "pyproject";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "hukkin";
-    repo = pname;
-    rev = version;
+    repo = "tomli";
+    rev = "refs/tags/${version}";
     hash = "sha256-v0ZMrHIIaGeORwD4JiBeLthmnKZODK5odZVL0SY4etA=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [
+    flit-core
+    installer
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ${python.interpreter} -m flit_core.wheel
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${python.interpreter} -m installer --prefix "$out" dist/*.whl
+    runHook postInstall
+  '';
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  pythonImportsCheck = [
+    "tomli"
+  ];
 
-  pythonImportsCheck = [ "tomli" ];
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
 
   passthru.tests = {
     # test downstream dependencies
