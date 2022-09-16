From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cyclonedx-python-lib: fix checkPhase
Date: Fri, 16 Sep 2022 16:56:58 +0000
Message-ID: <191525.patch.383f3704160e@nixpkgs.nixlore.dev>
In-Reply-To: <191525@nixpkgs.nixlore.dev>
References: <191525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191525/commits/383f3704160e22957fe18cdde8497000c7d8e5d8
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit tests for this package require the tests directory to be on the
PYTHONPATH. We also can switch to pytest to run most of the
TestOutputJson test cases, explicitly disabling the few that require
network access.
---
 .../cyclonedx-python-lib/default.nix               | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 731aef1c647f..7704e7b8d5a4 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -6,6 +6,7 @@
 , lxml
 , packageurl-python
 , poetry-core
+, pytestCheckHook
 , python
 , pythonOlder
 , requirements-parser
@@ -14,7 +15,6 @@
 , toml
 , types-setuptools
 , types-toml
-, unittestCheckHook
 , xmldiff
 }:
 
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    unittestCheckHook
+    pytestCheckHook
     jsonschema
     lxml
     xmldiff
@@ -59,9 +59,17 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    rm tests/test_output_json.py
+    export PYTHONPATH=tests''${PYTHONPATH+:$PYTHONPATH}
   '';
 
+  pytestFlagsArray = [ "tests/" ];
+
+  disabledTests = [
+    # These tests require network access.
+    "test_bom_v1_3_with_metadata_component"
+    "test_bom_v1_4_with_metadata_component"
+  ];
+
   meta = with lib; {
     description = "Python library for generating CycloneDX SBOMs";
     homepage = "https://github.com/CycloneDX/cyclonedx-python-lib";
