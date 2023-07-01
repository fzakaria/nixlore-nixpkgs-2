From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.openapi-spec-validator: remove superfluous comments
Date: Sat, 01 Jul 2023 19:27:24 +0000
Message-ID: <240966.patch.4cf07ca3d00f@nixpkgs.nixlore.dev>
In-Reply-To: <240966@nixpkgs.nixlore.dev>
References: <240966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240966/commits/4cf07ca3d00fc886273b79fa8e3c8524e99fe961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openapi-spec-validator/default.nix    | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
index 5bcbca949fd1..fa1600fc4ae5 100644
--- a/pkgs/development/python-modules/openapi-spec-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-spec-validator/default.nix
@@ -3,19 +3,13 @@
 , pythonOlder
 , fetchFromGitHub
 , poetry-core
-
-# propagates
 , importlib-resources
 , jsonschema
 , jsonschema-spec
 , lazy-object-proxy
 , openapi-schema-validator
 , pyyaml
-
-# optional
 , requests
-
-# tests
 , mock
 , pytestCheckHook
 }:
@@ -27,7 +21,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  # no tests via pypi sdist
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = pname;
@@ -61,7 +54,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # network access
+    # Test require network access
     "test_default_valid"
     "test_urllib_valid"
     "test_valid"
