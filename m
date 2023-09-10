From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sqlalchemy-utils: 0.40.0 -> 0.41.1
Date: Sun, 10 Sep 2023 07:28:04 +0000
Message-ID: <254343.patch.4567d5ee3ecf@nixpkgs.nixlore.dev>
In-Reply-To: <254343@nixpkgs.nixlore.dev>
References: <254343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254343/commits/4567d5ee3ecf0d6eecf088b35a649ca73f62429c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kvesteri/sqlalchemy-utils/releases/tag/0.41.1
---
 .../sqlalchemy-utils/default.nix              | 113 ++++++++++--------
 1 file changed, 65 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index d3ad0bf97038..25ea1eb2f9f9 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -1,49 +1,44 @@
 { lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-
-# runtime
-, importlib-metadata
-, sqlalchemy
-
-# optionals
-, babel
 , arrow
-, pendulum
-#, intervals
-, phonenumbers
-, passlib
+, babel
+, backports-zoneinfo
+, buildPythonPackage
 , colour
-, python-dateutil
-, furl
 , cryptography
-
-# tests
-, pytestCheckHook
-, pygments
-, jinja2
 , docutils
+, fetchPypi
 , flexmock
+, furl
+, importlib-metadata
+#, intervals
+, jinja2
+, passlib
+, pendulum
+, pg8000
+, phonenumbers
 , psycopg2
 , psycopg2cffi
-, pg8000
-, pytz
-, backports-zoneinfo
+, pygments
 , pymysql
 , pyodbc
-
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+, pytz
+, sqlalchemy
 }:
 
 buildPythonPackage rec {
   pname = "sqlalchemy-utils";
-  version = "0.40.0";
+  version = "0.41.1";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit version;
     pname = "SQLAlchemy-Utils";
-    hash = "sha256-r4AwiaeSmAP662FzuQ8p0aZ60C8dHnMvQLBUqOs8c3A=";
+    hash = "sha256-ohgb/wHuuER544Vx0sBxjrUgQvmv2MGU0NAod+hLfXQ=";
   };
 
   patches = [
@@ -57,47 +52,69 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies = {
-    babel = [ babel ];
-    arrow = [ arrow ];
-    pendulum = [ pendulum ];
+    babel = [
+      babel
+    ];
+    arrow = [
+      arrow
+    ];
+    pendulum = [
+      pendulum
+    ];
     #intervals = [ intervals ];
-    phone = [ phonenumbers ];
-    password = [ passlib ];
-    color = [ colour ];
-    timezone = [ python-dateutil ];
-    url = [ furl ];
-    encrypted = [ cryptography ];
+    phone = [
+      phonenumbers
+    ];
+    password = [
+      passlib
+    ];
+    color = [
+      colour
+    ];
+    timezone = [
+      python-dateutil
+    ];
+    url = [
+      furl
+    ];
+    encrypted = [
+      cryptography
+    ];
   };
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pygments
-    jinja2
     docutils
     flexmock
+    jinja2
+    pg8000
     psycopg2
     psycopg2cffi
-    pg8000
-    pytz
-    python-dateutil
+    pygments
     pymysql
     pyodbc
+    pytestCheckHook
+    pytz
   ]
   ++ lib.flatten (builtins.attrValues passthru.optional-dependencies)
   ++ lib.optionals (pythonOlder "3.9") [
     backports-zoneinfo
   ];
 
-  pytestFlagsArray = [
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresCreateDatabaseCloseConnection::test_create_database_twice"
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresPg8000::test_create_and_drop"
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresPsycoPG2CFFI::test_create_and_drop"
+  disabledTests = [
+    # Tests are failing
+    "test_create_database_twice"
+    "test_create_and_drop"
+    "test_create_and_drop"
+  ];
+
+  pythonImportsCheck = [
+    "sqlalchemy_utils"
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/kvesteri/sqlalchemy-utils/releases/tag/${version}";
-    homepage = "https://github.com/kvesteri/sqlalchemy-utils";
     description = "Various utility functions and datatypes for SQLAlchemy";
+    homepage = "https://github.com/kvesteri/sqlalchemy-utils";
+    changelog = "https://github.com/kvesteri/sqlalchemy-utils/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ eadwu ];
   };
