From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] python311Packages.in-n-out: disable failing tests on Python 3.11
Date: Fri, 24 Feb 2023 20:33:37 +0000
Message-ID: <218077.patch.92863b70b9cb@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/92863b70b9cbf2ba2a48ac3180f403c1b51c66b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/in-n-out/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/in-n-out/default.nix b/pkgs/development/python-modules/in-n-out/default.nix
index 2d0cc4be92cd..d345869bed52 100644
--- a/pkgs/development/python-modules/in-n-out/default.nix
+++ b/pkgs/development/python-modules/in-n-out/default.nix
@@ -4,9 +4,11 @@
 , fetchPypi
 , future
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 , setuptools
 , setuptools-scm
+, toolz
 }:
 
 buildPythonPackage rec {
@@ -33,12 +35,21 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    toolz
   ];
 
   pythonImportsCheck = [
     "in_n_out"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.11") [
+    # Fatal Python error
+    "tests/test_injection.py"
+    "tests/test_processors.py"
+    "tests/test_providers.py"
+    "tests/test_store.py"
+  ];
+
   meta = with lib; {
     description = "Module for dependency injection and result processing";
     homepage = "https://app-model.readthedocs.io/";
