From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpkgs-fmt
Date: Thu, 20 Jan 2022 15:27:21 +0000
Message-ID: <155896.patch.3c258a53e159@nixpkgs.nixlore.dev>
In-Reply-To: <155896@nixpkgs.nixlore.dev>
References: <155896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155896/commits/3c258a53e159c9308a0555eb1b42c8695866228a
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s3transfer/default.nix     | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index 3b4610da2c31..3b07fe5b6d40 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -1,5 +1,14 @@
-{ lib, botocore, buildPythonPackage, docutils, fetchFromGitHub, mock
-, pytestCheckHook, pythonOlder, stdenv, wheel }:
+{ lib
+, botocore
+, buildPythonPackage
+, docutils
+, fetchFromGitHub
+, mock
+, pytestCheckHook
+, pythonOlder
+, stdenv
+, wheel
+}:
 
 buildPythonPackage rec {
   pname = "s3transfer";
@@ -15,16 +24,9 @@ buildPythonPackage rec {
     hash = "sha256-0Dl7oKB2xxq/a8do3HgBUIGay88yOGBUdOGo+QCtnUE=";
   };
 
-  propagatedBuildInputs = [
-    botocore
-  ];
+  propagatedBuildInputs = [ botocore ];
 
-  buildInputs = [
-    docutils
-    mock
-    pytestCheckHook
-    wheel
-  ];
+  buildInputs = [ docutils mock pytestCheckHook wheel ];
 
   disabledTestPaths = [
     # Requires network access
@@ -35,10 +37,10 @@ buildPythonPackage rec {
     "tests/integration/test_s3transfer.py"
     "tests/integration/test_upload.py"
   ] ++
-    # There was a change in python 3.8 that defaults multiprocessing to spawn instead of fork on macOS
-    # See https://bugs.python.org/issue33725 and https://github.com/python/cpython/pull/13603.
-    # I suspect the underlying issue here is that upstream tests aren't compatible with spawn multiprocessing, and pass on linux where the default is still fork
-    lib.optionals stdenv.isDarwin [ "tests/unit/test_compat.py" ];
+  # There was a change in python 3.8 that defaults multiprocessing to spawn instead of fork on macOS
+  # See https://bugs.python.org/issue33725 and https://github.com/python/cpython/pull/13603.
+  # I suspect the underlying issue here is that upstream tests aren't compatible with spawn multiprocessing, and pass on linux where the default is still fork
+  lib.optionals stdenv.isDarwin [ "tests/unit/test_compat.py" ];
 
   pythonImportsCheck = [ "s3transfer" ];
 
