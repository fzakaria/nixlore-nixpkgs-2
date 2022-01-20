From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.s3transfer: ignore test_compat on darwin
Date: Thu, 20 Jan 2022 15:27:20 +0000
Message-ID: <155896.patch.8a18354a3247@nixpkgs.nixlore.dev>
In-Reply-To: <155896@nixpkgs.nixlore.dev>
References: <155896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155896/commits/8a18354a3247a714d99275c20243e492525a647d
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tests fails on darwin due to a switch on python 3.8 on MacOS from
fork to spawn. See
https://github.com/NixOS/nixpkgs/pull/154280 for more information.
---
 .../python-modules/s3transfer/default.nix     | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index d1d428bcba47..3b4610da2c31 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -1,13 +1,5 @@
-{ lib
-, botocore
-, buildPythonPackage
-, docutils
-, fetchFromGitHub
-, mock
-, pytestCheckHook
-, pythonOlder
-, wheel
-}:
+{ lib, botocore, buildPythonPackage, docutils, fetchFromGitHub, mock
+, pytestCheckHook, pythonOlder, stdenv, wheel }:
 
 buildPythonPackage rec {
   pname = "s3transfer";
@@ -42,11 +34,13 @@ buildPythonPackage rec {
     "tests/integration/test_processpool.py"
     "tests/integration/test_s3transfer.py"
     "tests/integration/test_upload.py"
-  ];
+  ] ++
+    # There was a change in python 3.8 that defaults multiprocessing to spawn instead of fork on macOS
+    # See https://bugs.python.org/issue33725 and https://github.com/python/cpython/pull/13603.
+    # I suspect the underlying issue here is that upstream tests aren't compatible with spawn multiprocessing, and pass on linux where the default is still fork
+    lib.optionals stdenv.isDarwin [ "tests/unit/test_compat.py" ];
 
-  pythonImportsCheck = [
-    "s3transfer"
-  ];
+  pythonImportsCheck = [ "s3transfer" ];
 
   meta = with lib; {
     description = "Library for managing Amazon S3 transfers";
