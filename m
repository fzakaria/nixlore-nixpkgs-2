From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pynamodb: switch to pytestCheckHook
Date: Fri, 28 Oct 2022 01:01:18 +0000
Message-ID: <198182.patch.40362d20663e@nixpkgs.nixlore.dev>
In-Reply-To: <198182@nixpkgs.nixlore.dev>
References: <198182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198182/commits/40362d20663ee5551b88d032b005709cc0ba1d98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- disable on older Python releases
- add optional-dependencies
---
 .../python-modules/pynamodb/default.nix       | 61 +++++++++++++++----
 1 file changed, 50 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pynamodb/default.nix b/pkgs/development/python-modules/pynamodb/default.nix
index b0a83e293e52..4844ebee9990 100644
--- a/pkgs/development/python-modules/pynamodb/default.nix
+++ b/pkgs/development/python-modules/pynamodb/default.nix
@@ -1,33 +1,72 @@
 { lib
-, buildPythonPackage
+, blinker
 , botocore
-, fetchPypi
-, mock
-, mypy
+, buildPythonPackage
+, fetchFromGitHub
+, pytest-mock
+, pytestCheckHook
 , python-dateutil
-, pytest
+, pythonOlder
 , requests
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "pynamodb";
   version = "5.2.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pynamodb";
+    repo = "PynamoDB";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-3Si0BCMofr38OuXoX8Tj9n3ITv3rH5hNfDQZvZWk79o=";
+  };
+
+  propagatedBuildInputs = [
+    python-dateutil
+    botocore
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
+  ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-lgGlHllIiwUy5RN9HJcMJT4XVKu6DihSQi6Usbfpp10=";
+  passthru.optional-dependencies = {
+    signal = [
+      blinker
+    ];
   };
 
-  propagatedBuildInputs = [ python-dateutil botocore ];
-  checkInputs = [ requests mock pytest mypy ];
+  checkInputs = [
+    pytest-mock
+    pytestCheckHook
+  ] ++ passthru.optional-dependencies.signal;
+
+  pythonImportsCheck = [
+    "pynamodb"
+  ];
+
+  disabledTests = [
+    # Tests requires credentials or network access
+    "test_binary_attribute_update"
+    "test_binary_set_attribute_update"
+    "test_connection_integration"
+    "test_make_api_call__happy_path"
+    "test_model_integration"
+    "test_sign_request"
+    "test_table_integration"
+    "test_transact"
+  ];
 
   meta = with lib; {
-    description = "A Pythonic interface for Amazon’s DynamoDB that supports Python 2 and 3.";
+    description = "Interface for Amazon’s DynamoDB";
     longDescription = ''
       DynamoDB is a great NoSQL service provided by Amazon, but the API is
       verbose. PynamoDB presents you with a simple, elegant API.
     '';
     homepage = "http://jlafon.io/pynamodb.html";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
