From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.databricks-cli: enable tests
Date: Sat, 10 Dec 2022 23:50:53 +0000
Message-ID: <205570.patch.ad109982a131@nixpkgs.nixlore.dev>
In-Reply-To: <205570@nixpkgs.nixlore.dev>
References: <205570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205570/commits/ad109982a131342b7153ff62346cc3569a919a3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/databricks-cli/default.nix | 56 +++++++++++++------
 1 file changed, 38 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix
index bc675c7633eb..a4923a0d9a47 100644
--- a/pkgs/development/python-modules/databricks-cli/default.nix
+++ b/pkgs/development/python-modules/databricks-cli/default.nix
@@ -1,44 +1,64 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , click
+, configparser
+, decorator
+, fetchFromGitHub
+, mock
 , oauthlib
+, pyjwt
+, pytestCheckHook
+, pythonOlder
 , requests
-, tabulate
+, requests-mock
 , six
-, configparser
-, pytest
+, tabulate
 }:
 
 buildPythonPackage rec {
   pname = "databricks-cli";
   version = "0.17.4";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vAxN0ILwM8tteXjKyspSYWmO/jpMcPUvmHYsONuSXOA=";
-  };
-
-  checkInputs = [
-    pytest
-  ];
+  disabled = pythonOlder "3.7";
 
-  checkPhase = "pytest tests";
-  # tests folder is missing in PyPI
-  doCheck = false;
+  src = fetchFromGitHub {
+    owner = "databricks";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-srrNxiOGrU1u5shssRssr8Hwdy20U4coOAjYsT7eTSA=";
+  };
 
   propagatedBuildInputs = [
     click
+    configparser
     oauthlib
+    pyjwt
     requests
-    tabulate
+    requests-mock
     six
-    configparser
+    tabulate
+  ];
+
+  checkInputs = [
+    decorator
+    mock
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Disabled due to option parsing which we don't have
+    "integration/dbfs/test_integration.py"
+    "integration/workspace/test_integration.py"
+  ];
+
+  pythonImportsCheck = [
+    "databricks_cli"
   ];
 
   meta = with lib; {
+    description = "Command line interface for Databricks";
     homepage = "https://github.com/databricks/databricks-cli";
-    description = "A command line interface for Databricks";
     changelog = "https://github.com/databricks/databricks-cli/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ tbenst ];
