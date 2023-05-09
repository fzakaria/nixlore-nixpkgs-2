From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy_1: init at 1.4.48
Date: Tue, 09 May 2023 22:04:38 +0000
Message-ID: <230967.patch.c0845b48cc2d@nixpkgs.nixlore.dev>
In-Reply-To: <230967@nixpkgs.nixlore.dev>
References: <230967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230967/commits/c0845b48cc2dd639678eb9c95873f0104b48fdf8
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlalchemy/1.nix           | 149 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  27 +++-
 2 files changed, 172 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/sqlalchemy/1.nix

diff --git a/pkgs/development/python-modules/sqlalchemy/1.nix b/pkgs/development/python-modules/sqlalchemy/1.nix
new file mode 100644
index 000000000000..e597a0742b8a
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy/1.nix
@@ -0,0 +1,149 @@
+{ lib
+, isPyPy
+, pythonOlder
+, fetchPypi
+, fetchFromGitHub
+, buildPythonPackage
+
+# build
+, cython
+
+# propagates
+, greenlet
+, typing-extensions
+
+# optionals
+, aiomysql
+, aiosqlite
+, asyncmy
+, asyncpg
+, cx_oracle
+, mariadb
+, mypy
+, mysql-connector
+, mysqlclient
+, oracledb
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
+, pytest-xdist
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "SQLAlchemy";
+  version = "1.4.48";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "sqlalchemy";
+    repo = "sqlalchemy";
+    rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-qyD3uoxEnD2pdVvwpUlSqHB3drD4Zg/+ov4CzLFIlLs=";
+  };
+
+  nativeBuildInputs = lib.optionals (!isPyPy) [
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    greenlet
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = lib.fix (self: {
+    asyncio = [
+      greenlet
+    ];
+    mypy = [
+      mypy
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
+      oracledb
+    ];
+    postgresql = [
+      psycopg2
+    ];
+    postgresql_pg8000 = [
+      pg8000
+    ];
+    postgresql_asyncpg = [
+      asyncpg
+    ] ++ self.asyncio;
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
+    ] ++ self.asyncio;
+    asyncmy = [
+      asyncmy
+    ] ++ self.asyncio;
+    aiosqlite = [
+      aiosqlite
+      typing-extensions
+    ] ++ self.asyncio;
+    sqlcipher = [
+      # TODO: sqlcipher3
+    ];
+  });
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+    mock
+  ];
+
+  disabledTestPaths = [
+    # typing correctness, not interesting
+    "test/ext/mypy"
+    # slow and high memory usage, not interesting
+    "test/aaa_profiling"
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
index 68742a794a1f..74740f062463 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11125,7 +11125,9 @@ self: super: with self; {
 
   snowflake-connector-python = callPackage ../development/python-modules/snowflake-connector-python { };
 
-  snowflake-sqlalchemy = callPackage ../development/python-modules/snowflake-sqlalchemy { };
+  snowflake-sqlalchemy = callPackage ../development/python-modules/snowflake-sqlalchemy {
+    sqlalchemy = sqlalchemy_1;
+  };
 
   snscrape = callPackage ../development/python-modules/snscrape { };
 
@@ -11411,13 +11413,28 @@ self: super: with self; {
 
   sqlalchemy = callPackage ../development/python-modules/sqlalchemy { };
 
+  sqlalchemy_1 = callPackage ../development/python-modules/sqlalchemy/1.nix { };
+
   sqlalchemy-citext = callPackage ../development/python-modules/sqlalchemy-citext { };
 
-  sqlalchemy-continuum = callPackage ../development/python-modules/sqlalchemy-continuum { };
+  sqlalchemy-continuum = callPackage ../development/python-modules/sqlalchemy-continuum rec {
+    sqlalchemy = sqlalchemy_1;
+    flask-sqlalchemy = self.flask-sqlalchemy.override {
+      inherit sqlalchemy;
+    };
+    sqlalchemy-utils = self.sqlalchemy-utils.override {
+      inherit sqlalchemy;
+    };
+    sqlalchemy-i18n = self.sqlalchemy-i18n.override {
+      inherit sqlalchemy sqlalchemy-utils;
+    };
+  };
 
   sqlalchemy-i18n = callPackage ../development/python-modules/sqlalchemy-i18n { };
 
-  sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield { };
+  sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield {
+    sqlalchemy = sqlalchemy_1;
+  };
 
   sqlalchemy-migrate = callPackage ../development/python-modules/sqlalchemy-migrate { };
 
@@ -11726,7 +11743,9 @@ self: super: with self; {
     inherit (pkgs) openssl;
   };
 
-  telethon-session-sqlalchemy = callPackage ../development/python-modules/telethon-session-sqlalchemy { };
+  telethon-session-sqlalchemy = callPackage ../development/python-modules/telethon-session-sqlalchemy {
+    sqlalchemy = sqlalchemy_1;
+  };
 
   teletype = callPackage ../development/python-modules/teletype { };
 
