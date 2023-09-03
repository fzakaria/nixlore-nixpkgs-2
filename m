From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python310Packages.psycopg: fix build after postgres output split
Date: Sun, 03 Sep 2023 15:34:55 +0000
Message-ID: <253149.patch.01db732d7a4d@nixpkgs.nixlore.dev>
In-Reply-To: <253149@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149/commits/01db732d7a4dc305fa47c76aad4d867f3b39fd44
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index e2d775f0b3b33..2b4852e9860ba 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , fetchurl
 , pythonOlder
 , substituteAll
@@ -79,6 +78,10 @@ let
       tomli
     ];
 
+    buildInputs = [
+      postgresql
+    ];
+
     # tested in psycopg
     doCheck = false;
 
@@ -173,7 +176,7 @@ buildPythonPackage rec {
     pytestCheckHook
     postgresql
   ]
-  ++ lib.optional (stdenv.isLinux) postgresqlTestHook
+  ++ lib.optional stdenv.isLinux postgresqlTestHook
   ++ passthru.optional-dependencies.c
   ++ passthru.optional-dependencies.pool;
 
@@ -184,7 +187,7 @@ buildPythonPackage rec {
 
   preCheck = ''
     cd ..
-  '' + lib.optionalString (stdenv.isLinux) ''
+  '' + lib.optionalString stdenv.isLinux ''
     export PSYCOPG_TEST_DSN="host=127.0.0.1 user=$PGUSER"
   '';
 
