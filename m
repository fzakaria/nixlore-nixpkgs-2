From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sqlalchemy: fix tests
Date: Tue, 23 Feb 2021 19:35:13 +0000
Message-ID: <114160.patch.02ffb79584a3@nixpkgs.nixlore.dev>
In-Reply-To: <114160@nixpkgs.nixlore.dev>
References: <114160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114160/commits/02ffb79584a3945b73728ade5ad50f5b5b6c3816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 83fd3e7b10b3..d693b0e1b9ea 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, fetchPypi, buildPythonPackage, isPy3k, isPy35
+, fetchpatch
 , mock
 , pysqlite
 , pytestCheckHook
@@ -13,6 +14,14 @@ buildPythonPackage rec {
     sha256 = "d2f25c7f410338d31666d7ddedfa67570900e248b940d186b48461bd4e5569a1";
   };
 
+  patches = [
+    # https://github.com/sqlalchemy/sqlalchemy/issues/5969
+    (fetchpatch {
+      url = "https://github.com/sqlalchemy/sqlalchemy/commit/7293b3dc0e9eb3dae84ffd831494b85355df8e73.patch";
+      sha256 = "1z61lzxamz74771ddlqmbxba1dcr77f016vqfcmb44dxb228w2db";
+    })
+  ];
+
   checkInputs = [
     pytestCheckHook
     mock
