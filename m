From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-expects-json: run some more tests
Date: Sat, 11 Mar 2023 06:20:54 +0000
Message-ID: <220613.patch.e78f2518fc5f@nixpkgs.nixlore.dev>
In-Reply-To: <220613@nixpkgs.nixlore.dev>
References: <220613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220613/commits/e78f2518fc5f455fc50108073caa11d61df256b4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../flask-expects-json/default.nix            | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-expects-json/default.nix b/pkgs/development/python-modules/flask-expects-json/default.nix
index cd08050f7e96..fd608b504451 100644
--- a/pkgs/development/python-modules/flask-expects-json/default.nix
+++ b/pkgs/development/python-modules/flask-expects-json/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , flask
 , jsonschema
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -17,10 +18,31 @@ buildPythonPackage rec {
     hash = "sha256-CUxuwqjjAb9Fy6xWtX1WtSANYaYr5//vY8k89KghYoQ=";
   };
 
-  propagatedBuildInputs = [ flask jsonschema ];
+  propagatedBuildInputs = [
+    flask
+    jsonschema
+  ] ++ flask.optional-dependencies.async;
 
-  # tests aren't included in sdist and don't pass on current flask
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "flask_expects_json"
+  ];
+
+  disabledTests = [
+    # https://github.com/Fischerfredl/flask-expects-json/issues/26
+    "test_check_mimetype"
+    "test_default_behaviour"
+    "test_default_gets_validated"
+    "test_format_validation_rejection"
+    "test_ignore_multiple"
+    "test_ignore_one"
+    "test_valid_decorator_no_schema_async"
+    "test_valid_decorator"
+    "test_validation_invalid"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/fischerfredl/flask-expects-json";
