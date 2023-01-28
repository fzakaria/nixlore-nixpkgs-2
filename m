From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.qcs-api-client: 0.21.2 -> 0.21.3
Date: Sat, 28 Jan 2023 09:21:11 +0000
Message-ID: <213124.patch.208f0fc6ab28@nixpkgs.nixlore.dev>
In-Reply-To: <213124@nixpkgs.nixlore.dev>
References: <213124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213124/commits/208f0fc6ab2844d748b3779e435a6c74361ecc94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/qcs-api-client-python/compare/refs/tags/v0.21.2...v0.21.3

Changelog: https://github.com/rigetti/qcs-api-client-python/releases/tag/v0.21.3
---
 .../python-modules/qcs-api-client/default.nix | 29 ++++++-------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-api-client/default.nix b/pkgs/development/python-modules/qcs-api-client/default.nix
index bd1cb25b1868..f8886e344c57 100644
--- a/pkgs/development/python-modules/qcs-api-client/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client/default.nix
@@ -10,6 +10,7 @@
 , pyjwt
 , pytest-asyncio
 , pytestCheckHook
+, pythonRelaxDepsHook
 , python-dateutil
 , pythonOlder
 , respx
@@ -20,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "qcs-api-client";
-  version = "0.21.2";
+  version = "0.21.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,11 +30,17 @@ buildPythonPackage rec {
     owner = "rigetti";
     repo = "qcs-api-client-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gQow1bNRPhUm4zRu2T5FpcgOTcS2F1TQIz8WP1K0Xww=";
+    hash = "sha256-GEsCyqawLX6fTICjAOOREsO5FsmV6U/5+sDOW1v+VKE=";
   };
 
+  pythonRelaxDeps = [
+    "attrs"
+    "httpx"
+  ];
+
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -63,24 +70,6 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'attrs = "^20.1.0"' 'attrs = "*"' \
-      --replace 'httpx = "^0.15.0"' 'httpx = "*"' \
-      --replace 'iso8601 = "^0.1.13"' 'iso8601 = "*"' \
-      --replace 'pydantic = "^1.7.2"' 'pydantic = "*"' \
-      --replace 'pyjwt = "^1.7.1"' 'pyjwt = "*"'
-  '';
-
-  disabledTestPaths = [
-    # Test is outdated
-    "tests/test_client/test_additional_properties.py"
-    "tests/test_client/test_auth.py"
-    "tests/test_client/test_client.py"
-    "tests/test_client/test_datetime.py"
-    "tests/test_imports.py"
-  ];
-
   pythonImportsCheck = [
     "qcs_api_client"
   ];
