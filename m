From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-pkcs11: use finalAttrs
Date: Sun, 13 Dec 2026 22:02:24 +0000
Message-ID: <602070.patch.b5f341aefc6f@nixpkgs.nixlore.dev>
In-Reply-To: <602070@nixpkgs.nixlore.dev>
References: <602070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602070/commits/b5f341aefc6f11bf9f073ee4d303f143628119db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-pkcs11/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-pkcs11/default.nix b/pkgs/development/python-modules/python-pkcs11/default.nix
index c40fe067bb68..2afad3f1913e 100644
--- a/pkgs/development/python-modules/python-pkcs11/default.nix
+++ b/pkgs/development/python-modules/python-pkcs11/default.nix
@@ -7,7 +7,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-pkcs11";
   version = "0.10.1";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "python-pkcs11";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fv3tkBp7wWLzMIPsRWF/ErUOGzkyVv4wJuUNawl2LwU=";
   };
 
@@ -34,10 +34,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pkcs11" ];
 
   meta = {
-    changelog = "https://github.com/pyauth/python-pkcs11/releases/tag/${src.tag}";
+    changelog = "https://github.com/pyauth/python-pkcs11/releases/tag/${finalAttrs.src.tag}";
     description = "PKCS#11/Cryptoki support for Python";
     homepage = "https://github.com/pyauth/python-pkcs11";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
