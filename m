From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy_1: bring back 1.x for .databases
Date: Sat, 11 Mar 2023 15:27:49 +0000
Message-ID: <220680.patch.aa1817595682@nixpkgs.nixlore.dev>
In-Reply-To: <220680@nixpkgs.nixlore.dev>
References: <220680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220680/commits/aa181759568261cab66efce9c68561928dee5059
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't have a patch to support 2.x yet.
---
 .../python-modules/sqlalchemy/1.nix           | 145 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   9 +-
 2 files changed, 152 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/sqlalchemy/1.nix

diff --git a/pkgs/development/python-modules/sqlalchemy/1.nix b/pkgs/development/python-modules/sqlalchemy/1.nix
new file mode 100644
index 000000000000..f378437b4723
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy/1.nix
@@ -0,0 +1,145 @@
+{ stdenv
+, lib
+, isPyPy
+, pythonOlder
+, fetchPypi
+, buildPythonPackage
+
+# build
+, cython
+
+# propagates
+, greenlet
+, importlib-metadata
+, typing-extensions
+
+# optionals
+, aiosqlite
+, asyncmy
+, asyncpg
+, cx_oracle
+, mariadb
+, mypy
+, mysql-connector
+, mysqlclient
+# TODO: oracledb
+, pg8000
+, psycopg
+, psycopg2
+, psycopg2cffi
+# TODO: pymssql
+, pymysql
+, pyodbc
+# TODO: sqlcipher3
+
+# tests
+, mock
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "SQLAlchemy";
+  version = "1.4.46";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aRO4JH2KKS74MVFipRkx4rQM6RaB8bbxj2lwRSAMSjA=";
+  };
+
+  nativeBuildInputs = lib.optionals (!isPyPy) [
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    greenlet
+    typing-extensions
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
+
+  passthru.optional-dependencies = rec {
+    asyncio = [
+      greenlet
+    ];
+    mypy = [
+      #mypy
+    ];
+    mssql = [
+      pyodbc
+    ];
+    mssql_pymysql = [
+      # TODO: pymssql
+    ];
+    mssql_pyodbc = [
+      pyodbc
+    ];
+    mysql = [
+      mysqlclient
+    ];
+    mysql_connector = [
+      mysql-connector
+    ];
+    mariadb_connector = [
+      mariadb
+    ];
+    oracle = [
+      cx_oracle
+    ];
+    oracle_oracledb = [
+      # TODO: oracledb
+    ];
+    postgresql = [
+      psycopg2
+    ];
+    postgresql_pg8000 = [
+      pg8000
+    ];
+    postgresql_asyncpg = [
+      asyncpg
+    ] ++ asyncio;
+    postgresql_psycopg2binary = [
+      psycopg2
+    ];
+    postgresql_psycopg2cffi = [
+      psycopg2cffi
+    ];
+    postgresql_psycopg = [
+      psycopg
+    ];
+    pymysql = [
+      pymysql
+    ];
+    aiomysql = [
+      aiomysql
+    ] ++ asyncio;
+    asyncmy = [
+      asyncmy
+    ] ++ asyncio;
+    aiosqlite = [
+      aiosqlite
+      typing-extensions
+    ] ++ asyncio;
+    sqlcipher = [
+      # TODO: sqlcipher3
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  # disable mem-usage tests on mac, has trouble serializing pickle files
+  disabledTests = lib.optionals stdenv.isDarwin [
+    "MemUsageWBackendTest"
+    "MemUsageTest"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    description = "The Python SQL toolkit and Object Relational Mapper";
+    homepage = "http://www.sqlalchemy.org/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ceb79506874b..0bf0428832ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2254,7 +2254,9 @@ self: super: with self; {
 
   dask-yarn = callPackage ../development/python-modules/dask-yarn { };
 
-  databases = callPackage ../development/python-modules/databases { };
+  databases = callPackage ../development/python-modules/databases {
+    sqlalchemy = sqlalchemy_1;
+  };
 
   databricks-cli = callPackage ../development/python-modules/databricks-cli { };
 
@@ -3302,7 +3304,9 @@ self: super: with self; {
 
   fastai = callPackage ../development/python-modules/fastai { };
 
-  fastapi = callPackage ../development/python-modules/fastapi { };
+  fastapi = callPackage ../development/python-modules/fastapi {
+    sqlalchemy = sqlalchemy_1;
+  };
 
   fastapi-mail = callPackage ../development/python-modules/fastapi-mail { };
 
@@ -11138,6 +11142,7 @@ self: super: with self; {
   spyse-python = callPackage ../development/python-modules/spyse-python { };
 
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
+  sqlalchemy_1 = callPackage ../development/python-modules/sqlalchemy/1.nix { };
 
   sqlalchemy-citext = callPackage ../development/python-modules/sqlalchemy-citext { };
 
