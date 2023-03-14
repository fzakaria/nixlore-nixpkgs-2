From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python310Packages.fsspec: 2022.10.0 -> 2023.1.0
Date: Tue, 14 Mar 2023 08:50:17 +0000
Message-ID: <221132.patch.39bcf885917b@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132/commits/39bcf885917b131f08cc385b91e9f52e6b46db8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fsspec/filesystem_spec/raw/2023.1.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/fsspec/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index 37adb4c8b533..68e342c21949 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -13,8 +13,6 @@
 , requests
 , smbprotocol
 , tqdm
-
-# optionals
 , adlfs
 , dask
 , distributed
@@ -31,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "fsspec";
-  version = "2022.10.0";
+  version = "2023.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -40,7 +38,7 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = "filesystem_spec";
     rev = version;
-    hash = "sha256-+lPt/zqI3Mkt+QRNXq+Dxm3h/ryZJsfrmayVi/BTtbg=";
+    hash = "sha256-SvqIgHFka/xTgFCoBnDPiL4tvwzA8LbvDvXPxW3IGvI=";
   };
 
   propagatedBuildInputs = [
@@ -137,6 +135,9 @@ buildPythonPackage rec {
     # test accesses this remote ftp server:
     # https://ftp.fau.de/debian-cd/current/amd64/log/success
     "test_find"
+    # Tests want to access S3
+    "test_urlpath_inference_errors"
+    "test_mismatch"
   ] ++ lib.optionals (stdenv.isDarwin) [
     # works locally on APFS, fails on hydra with AssertionError comparing timestamps
     # darwin hydra builder uses HFS+ and has only one second timestamp resolution
