From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ariadne: 0.16.1 -> 0.17.0
Date: Wed, 28 Dec 2022 22:32:56 +0000
Message-ID: <208163.patch.be19cfc4d3dc@nixpkgs.nixlore.dev>
In-Reply-To: <208163@nixpkgs.nixlore.dev>
References: <208163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208163/commits/be19cfc4d3dc1806097c628dd403b6e722e47b9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mirumee/ariadne/blob/0.17.0/CHANGELOG.md
---
 .../python-modules/ariadne/default.nix        | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index 5cc178db5b79..008527ef9112 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -7,6 +7,7 @@
 , pytest-asyncio
 , pytest-mock
 , pytestCheckHook
+, pythonOlder
 , snapshottest
 , starlette
 , typing-extensions
@@ -15,13 +16,16 @@
 
 buildPythonPackage rec {
   pname = "ariadne";
-  version = "0.16.1";
+  version = "0.17.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "mirumee";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-HiIg+80vaMzQdqF2JKzP7oZzfpqSTrumXmUHGLT/wF8=";
+    hash = "sha256-LRsijp2N0L4QCvPt0vWBX0qE4yqDDKtMcTBQ/eAkljA=";
   };
 
   propagatedBuildInputs = [
@@ -40,6 +44,17 @@ buildPythonPackage rec {
     werkzeug
   ];
 
+  pythonImportsCheck = [
+    "ariadne"
+  ];
+
+  disabledTests = [
+    # TypeError: TestClient.request() got an unexpected keyword argument 'content'
+    "test_attempt_parse_request_missing_content_type_raises_bad_request_error"
+    "test_attempt_parse_non_json_request_raises_bad_request_error"
+    "test_attempt_parse_non_json_request_body_raises_bad_request_error"
+  ];
+
   meta = with lib; {
     description = "Python library for implementing GraphQL servers using schema-first approach";
     homepage = "https://ariadnegraphql.org";
