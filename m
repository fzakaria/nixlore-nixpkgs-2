From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python310Packages.flit-core: Use boostrapping method
Date: Wed, 17 May 2023 15:42:46 +0000
Message-ID: <232451.patch.850eae109ca0@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/850eae109ca0fee4f890eb1deec541a51f7c07b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flit-core build is getting more adoption lately, which leads to
otherwise unresolvable cyclic dependency chains.
---
 .../python-modules/flit-core/default.nix      | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
index d0b83d30ea27..6db011ff7a17 100644
--- a/pkgs/development/python-modules/flit-core/default.nix
+++ b/pkgs/development/python-modules/flit-core/default.nix
@@ -2,12 +2,17 @@
 , buildPythonPackage
 , callPackage
 , flit
+, python
 }:
 
-buildPythonPackage rec {
+# This package uses a bootstrapping process, to escape cyclic
+# dependency chains. See
+# https://flit.pypa.io/en/latest/bootstrap.html
+
+buildPythonPackage {
   pname = "flit-core";
   inherit (flit) version;
-  format = "pyproject";
+  format = "other";
 
   outputs = [
     "out"
@@ -20,11 +25,27 @@ buildPythonPackage rec {
     cd flit_core
   '';
 
+  buildPhase = ''
+    runHook preBuild
+    ${python.interpreter} -m flit_core.wheel
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${python.interpreter} bootstrap_install.py --installdir $out/${python.sitePackages} dist/*.whl
+    runHook postInstall
+  '';
+
   postInstall = ''
     mkdir $testsout
-    cp -R ../tests $testsout/tests
+    mv ../tests $testsout/tests
   '';
 
+  pythonImportsCheck = [
+    "flit_core"
+  ];
+
   # check in passthru.tests.pytest to escape infinite recursion with setuptools-scm
   doCheck = false;
 
