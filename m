From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ariadne: fix build
Date: Mon, 29 May 2023 03:41:00 +0000
Message-ID: <234726.patch.6b1d2713ba56@nixpkgs.nixlore.dev>
In-Reply-To: <234726@nixpkgs.nixlore.dev>
References: <234726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234726/commits/6b1d2713ba562f5c7dbaf7a875a2bedd245ec272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the format and disable tests that require an unpackaged dependency.

(cherry picked from commit e39ea12e317807cf2af3f26f4889a838544bc228)
---
 pkgs/development/python-modules/ariadne/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index 9397cd7765c4..23d45893fe4f 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, hatchling
 , freezegun
 , graphql-core
 , opentracing
@@ -17,7 +18,7 @@
 buildPythonPackage rec {
   pname = "ariadne";
   version = "0.18.1";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -28,6 +29,10 @@ buildPythonPackage rec {
     hash = "sha256-E7uC+l0Yjol8UPLF4CV+PN49tOUJXNUS5yYdF1oyfwU=";
   };
 
+  nativeBuildInputs = [
+    hatchling
+  ];
+
   propagatedBuildInputs = [
     graphql-core
     starlette
@@ -55,6 +60,12 @@ buildPythonPackage rec {
     "test_attempt_parse_non_json_request_body_raises_bad_request_error"
   ];
 
+  disabledTestPaths = [
+    # missing graphql-sync-dataloader test dep
+    "tests/test_dataloaders.py"
+    "tests/wsgi/test_configuration.py"
+  ];
+
   meta = with lib; {
     description = "Python library for implementing GraphQL servers using schema-first approach";
     homepage = "https://ariadnegraphql.org";
