From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ovh: 1.0.1 -> 1.1.0
Date: Wed, 12 Apr 2023 19:42:17 +0000
Message-ID: <225934.patch.470b09cf881c@nixpkgs.nixlore.dev>
In-Reply-To: <225934@nixpkgs.nixlore.dev>
References: <225934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225934/commits/470b09cf881cfc3502789d74012538bf3beebb39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ovh/python-ovh/blob/v1.1.0/CHANGELOG.md
---
 .../python-modules/ovh/default.nix            | 39 +++++++++----------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/ovh/default.nix b/pkgs/development/python-modules/ovh/default.nix
index 4cb47f7b3cce..7ac42a4ff0de 100644
--- a/pkgs/development/python-modules/ovh/default.nix
+++ b/pkgs/development/python-modules/ovh/default.nix
@@ -1,44 +1,43 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, mock
-, nose
+, pytestCheckHook
+, pythonOlder
 , requests
-, yanc
 }:
 
 buildPythonPackage rec {
   pname = "ovh";
-  version = "1.0.0";
+  version = "1.1.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-IQzwu0gwfPNPOLQLCO99KL5Hu2094Y+acQBFXVGzHhU=";
+    hash = "sha256-EI+bWjtHEZPOSkWJx3gvS8y//gugMWl3TrBHKsKO9nk=";
   };
 
   propagatedBuildInputs = [
     requests
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
-    mock
-    nose
-    yanc
+    pytestCheckHook
   ];
 
-  # requires network
-  checkPhase = ''
-    nosetests . \
-      -e test_config_get_conf \
-      -e test_config_get_custom_conf \
-      -e test_endpoints \
-      -e test_init_from_custom_config
-  '';
+  pythonImportsCheck = [
+    "ovh"
+  ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_config_from_files"
+    "test_config_from_given_config_file"
+    "test_config_from_invalid_ini_file"
+    "test_config_from_only_one_file"
+    "test_endpoints"
+  ];
 
   meta = with lib; {
     description = "Thin wrapper around OVH's APIs";
