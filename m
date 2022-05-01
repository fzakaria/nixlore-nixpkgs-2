From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python310Packages.smart-open: 5.2.1 -> 6.0.0
Date: Sun, 01 May 2022 11:09:09 +0000
Message-ID: <171121.patch.ce38d2669c70@nixpkgs.nixlore.dev>
In-Reply-To: <171121@nixpkgs.nixlore.dev>
References: <171121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171121/commits/ce38d2669c70cde5bc4a130e65bf0d74d604914c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smart-open/default.nix     | 34 +++++--------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index bbe8b1b468ee..b124a7c887e9 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -9,21 +9,21 @@
 , google-cloud-storage
 , requests
 , moto
-, parameterizedtestcase
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "smart-open";
-  version = "5.2.1";
+  version = "6.0.0";
+  format = "setuptools";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "RaRe-Technologies";
     repo = "smart_open";
     rev = "v${version}";
-    sha256 = "13a1qsb4vwrhx45hz4qcl0d7bgv20ai5vsy7cq0q6qbj212nff19";
+    sha256 = "sha256-FEIJ1DBW0mz7n+J03C1Lg8uAs2ZxI0giM7+mvuNPyGg=";
   };
 
   propagatedBuildInputs = [
@@ -37,35 +37,17 @@ buildPythonPackage rec {
 
   checkInputs = [
     moto
-    parameterizedtestcase
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "smart_open" ];
-
-  disabledTestPaths = [
-    "smart_open/tests/test_http.py"
-    "smart_open/tests/test_s3.py"
-    "smart_open/tests/test_s3_version.py"
-    "smart_open/tests/test_sanity.py"
+  pytestFlagsArray = [
+    "smart_open"
   ];
 
-  disabledTests = [
-    "test_compression_invalid"
-    "test_gs_uri_contains_question_mark"
-    "test_gzip_compress_sanity"
-    "test_http"
-    "test_ignore_ext"
-    "test_initialize_write"
-    "test_read_explicit"
-    "test_s3_handles_querystring"
-    "test_s3_uri_contains_question_mark"
-    "test_webhdfs"
-    "test_write"
+  pythonImportsCheck = [
+    "smart_open"
   ];
 
-  pythonImportsCheck = [ "smart_open" ];
-
   meta = with lib; {
     description = "Library for efficient streaming of very large file";
     homepage = "https://github.com/RaRe-Technologies/smart_open";
