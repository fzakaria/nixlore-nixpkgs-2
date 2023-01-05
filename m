From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.base58: Pass py into checkInputs
Date: Thu, 05 Jan 2023 15:15:24 +0000
Message-ID: <209180.patch.96649b692749@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/96649b692749e1fe14459e7809e8c50d9efa0dcb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/base58/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index 6fe7a111b5d4..416eba18dec3 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, py
 , pyhamcrest
 , pytest-benchmark
 , pytestCheckHook
@@ -10,6 +11,7 @@
 buildPythonPackage rec {
   pname = "base58";
   version = "2.1.1";
+  format = "setuptools";
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
@@ -18,6 +20,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [
+    py
     pyhamcrest
     pytest-benchmark
     pytestCheckHook
