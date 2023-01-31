From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ormar: 0.12.0 -> 0.12.1
Date: Tue, 31 Jan 2023 14:03:23 +0000
Message-ID: <213777.patch.3249492be409@nixpkgs.nixlore.dev>
In-Reply-To: <213777@nixpkgs.nixlore.dev>
References: <213777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213777/commits/3249492be409791a5aefc6e8f117d5f0776498ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/collerek/ormar/releases/tag/0.12.1
---
 .../python-modules/ormar/default.nix          | 62 ++++++++++++++-----
 1 file changed, 47 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
index 9f7afc2457b6..90b56b3cd4d7 100644
--- a/pkgs/development/python-modules/ormar/default.nix
+++ b/pkgs/development/python-modules/ormar/default.nix
@@ -11,6 +11,7 @@
 , httpx
 , importlib-metadata
 , mysqlclient
+, nest-asyncio
 , orjson
 , poetry-core
 , psycopg2
@@ -26,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "ormar";
-  version = "0.12.0";
+  version = "0.12.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -35,7 +36,7 @@ buildPythonPackage rec {
     owner = "collerek";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-B6dC9+t/pe7vsPb7rkGAbJWLfCAF7lIElFvt1pUu5yA=";
+    hash = "sha256-7d0vmYDN1EjzNWmylb/As4ywo8YYzQ88UwigIsVnwMM=";
   };
 
   pythonRelaxDeps = [
@@ -50,32 +51,63 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    aiomysql
-    aiosqlite
-    asyncpg
-    cryptography
     databases
-    orjson
     psycopg2
     pydantic
     sqlalchemy
+    psycopg2
   ] ++ lib.optionals (pythonOlder "3.8") [
     typing-extensions
     importlib-metadata
   ];
 
+  passthru.optional-dependencies = {
+    postgresql = [
+      asyncpg
+    ];
+    postgres = [
+      asyncpg
+    ];
+    aiopg = [
+      aiopg
+    ];
+    mysql = [
+      aiomysql
+    ];
+    sqlite = [
+      aiosqlite
+    ];
+    orjson = [
+      orjson
+    ];
+    crypto = [
+      cryptography
+    ];
+    all = [
+      aiomysql
+      aiopg
+      aiosqlite
+      asyncpg
+      cryptography
+      mysqlclient
+      orjson
+      pymysql
+    ];
+  };
+
   nativeCheckInputs = [
-    aiomysql
-    aiopg
-    aiosqlite
-    asyncpg
+    pytestCheckHook
+  ];
+
+  checkInputs = [
     fastapi
     httpx
-    mysqlclient
-    psycopg2
-    pymysql
+    nest-asyncio
     pytest-asyncio
-    pytestCheckHook
+  ] ++ passthru.optional-dependencies.all;
+
+  disabledTestPaths = [
+    "benchmarks/test_benchmark_*.py"
   ];
 
   disabledTests = [
