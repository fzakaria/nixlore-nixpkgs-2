From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/79] pythonPackages.fastecdsa: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:06 +0000
Message-ID: <115365.patch.fafbbc1ab27f@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/fafbbc1ab27fe4a5a770cc8402b226b047e10abb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastecdsa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
index 04d9da87c5c1..2f4a9e820f8f 100644
--- a/pkgs/development/python-modules/fastecdsa/default.nix
+++ b/pkgs/development/python-modules/fastecdsa/default.nix
@@ -19,15 +19,15 @@ buildPythonPackage rec {
   checkInputs = [ pytestCheckHook ];
 
   # skip tests which require being online to download test vectors
-  pytestFlags = [
-     "--ignore=fastecdsa/tests/test_wycheproof_vectors.py"
-     "--ignore=fastecdsa/tests/test_rfc6979_ecdsa.py"
+  disabledTestPaths = [
+     "fastecdsa/tests/test_wycheproof_vectors.py"
+     "fastecdsa/tests/test_rfc6979_ecdsa.py"
   ];
 
   # skip tests for now, they fail with
   # ImportError: cannot import name '_ecdsa' from 'fastecdsa'
   # but the installed package works just fine
-  doCheck = false;
+  # doCheck = false;
 
   pythonImportsCheck = [ "fastecdsa" ];
 
