From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.apispec: disable failing tests
Date: Sat, 21 Jan 2023 15:26:09 +0000
Message-ID: <211949.patch.277563070d55@nixpkgs.nixlore.dev>
In-Reply-To: <211949@nixpkgs.nixlore.dev>
References: <211949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211949/commits/277563070d55571feac09aeb1f2c217a085cd214
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apispec/default.nix         | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/apispec/default.nix b/pkgs/development/python-modules/apispec/default.nix
index 39a6a7662851..08a857fb65fa 100644
--- a/pkgs/development/python-modules/apispec/default.nix
+++ b/pkgs/development/python-modules/apispec/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , marshmallow
 , mock
 , openapi-spec-validator
@@ -17,9 +17,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-522Atznt70viEwkqY4Stf9kzun1k9tWgr/jU2hvveIc=";
+  src = fetchFromGitHub {
+    owner = "marshmallow-code";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-mFbWvJbg7LRC6Z8z4B2XVe/hg1K5i1a8VjKsPd93DJ8=";
   };
 
   propagatedBuildInputs = [
@@ -38,9 +40,17 @@ buildPythonPackage rec {
     "apispec"
   ];
 
+  disabledTestPaths = [
+    # https://github.com/marshmallow-code/apispec/pull/805
+    "tests/test_ext_marshmallow_field.py"
+    "tests/test_ext_marshmallow.py"
+    "tests/test_ext_marshmallow_openapi.py"
+  ];
+
   meta = with lib; {
     description = "A pluggable API specification generator with support for the OpenAPI Specification";
     homepage = "https://github.com/marshmallow-code/apispec";
+    changelog = "https://github.com/marshmallow-code/apispec/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ costrouc ];
   };
