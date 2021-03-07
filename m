From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/81] pythonPackages.fastecdsa: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:12 +0000
Message-ID: <115303.patch.714cd6b1fc3a@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/714cd6b1fc3ae28b8b87f8eb616b6e8bfda1a16a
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
 
