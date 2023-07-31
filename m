From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.requests-cache: 0.9.8 -> 1.1.0
Date: Mon, 31 Jul 2023 01:31:49 +0000
Message-ID: <246279.patch.fa74e63ca0f8@nixpkgs.nixlore.dev>
In-Reply-To: <246279@nixpkgs.nixlore.dev>
References: <246279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246279/commits/fa74e63ca0f802a4dd793f16980fd2a2bed5affb
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests-cache/default.nix | 50 +++++++++++--------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index f85d2b2debe8..1ec18093cfa6 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -1,32 +1,34 @@
 { lib
-, appdirs
 , attrs
-, buildPythonPackage
-, bson
 , boto3
 , botocore
+, bson
+, buildPythonPackage
 , cattrs
-, exceptiongroup
 , fetchFromGitHub
 , itsdangerous
+, platformdirs
 , poetry-core
 , pymongo
+, pytest-httpbin
 , pytestCheckHook
 , pythonOlder
 , pyyaml
 , redis
 , requests
 , requests-mock
+, responses
 , rich
+, time-machine
 , timeout-decorator
 , ujson
-, urllib3
 , url-normalize
+, urllib3
 }:
 
 buildPythonPackage rec {
   pname = "requests-cache";
-  version = "0.9.8";
+  version = "1.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -35,7 +37,7 @@ buildPythonPackage rec {
     owner = "requests-cache";
     repo = "requests-cache";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Xbzbwz80xY8IDPDhZEUhmmiCFJZvSQMQ6EmE4EL7QGo=";
+    hash = "sha256-kJqy7aK67JFtmsrwMtze/wTM9qch9YYj2eUzGJRJreQ=";
   };
 
   nativeBuildInputs = [
@@ -43,10 +45,9 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    appdirs
     attrs
     cattrs
-    exceptiongroup
+    platformdirs
     requests
     urllib3
     url-normalize
@@ -57,7 +58,7 @@ buildPythonPackage rec {
       boto3
       botocore
     ];
-    mongodbo = [
+    mongodb = [
       pymongo
     ];
     redis = [
@@ -77,27 +78,34 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    # https://requests-cache.readthedocs.io/en/stable/project_info/contributing.html#integration-test-alternatives
+    pytest-httpbin
     requests-mock
+    responses
     rich
     timeout-decorator
-  ]
-  ++ passthru.optional-dependencies.json
-  ++ passthru.optional-dependencies.security;
+    time-machine
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d);
+    # https://requests-cache.readthedocs.io/en/stable/project_info/contributing.html#integration-test-alternatives
+    export USE_PYTEST_HTTPBIN=true;
   '';
 
-  pytestFlagsArray = [
-    # Integration tests require local DBs
-    "tests/unit"
+  disabledTests = [
+    "test_use_temp"
   ];
 
-  disabledTests = [
-    # Tests are flaky in the sandbox
-    "test_remove_expired_responses"
+  disabledTestPaths = [
+    # Integration tests require local DBs
+    "tests/integration/test_dynamodb.py"
+    "tests/integration/test_mongodb.py"
+    "tests/integration/test_redis.py"
+    "tests/integration/test_upgrade.py"
   ];
 
   pythonImportsCheck = [
