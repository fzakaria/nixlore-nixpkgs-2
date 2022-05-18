From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.qcs-api-client: 0.20.14 -> 0.20.17
Date: Wed, 18 May 2022 18:14:19 +0000
Message-ID: <173524.patch.98dd18352c57@nixpkgs.nixlore.dev>
In-Reply-To: <173524@nixpkgs.nixlore.dev>
References: <173524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173524/commits/98dd18352c5795a3cb3629aab072b53fd25036e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qcs-api-client/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-api-client/default.nix b/pkgs/development/python-modules/qcs-api-client/default.nix
index 277deddbbee4..62adb2afd654 100644
--- a/pkgs/development/python-modules/qcs-api-client/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "qcs-api-client";
-  version = "0.20.14";
+  version = "0.20.17";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "rigetti";
     repo = "qcs-api-client-python";
     rev = "v${version}";
-    hash = "sha256-5xRjjy+4i2JgYOXK35d4uqAyJhQgm6VUx72YoooXgSk=";
+    hash = "sha256-5YGMBoykMtXZgdHubQJKwRqntDPnR6/qsWJc1cYk8CA=";
   };
 
   nativeBuildInputs = [
@@ -74,8 +74,9 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Test is outdated
-    "tests/test_client/test_client.py"
     "tests/test_client/test_additional_properties.py"
+    "tests/test_client/test_auth.py"
+    "tests/test_client/test_client.py"
     "tests/test_client/test_datetime.py"
     "tests/test_imports.py"
   ];
