From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.sqlalchemy-jsonfield: init at 1.0.0
Date: Sat, 12 Dec 2020 00:09:51 +0000
Message-ID: <106696.patch.1ae6d3296bc9@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696/commits/1ae6d3296bc9b91f300ae562ddcdf0f535517af5
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of apache-airflow
---
 .../sqlalchemy-jsonfield/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
new file mode 100644
index 000000000000..9ce5bddbb1d7
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, setuptools_scm
+, sqlalchemy
+, typing
+  # Check Inputs
+, pytestCheckHook
+, psycopg2
+, pymysql
+}:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy-jsonfield";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    pname = "SQLAlchemy-JSONField";
+    inherit version;
+    sha256 = "766d0b25bdebf53f67ccfaf9975987f921965987b37bae3a95ba6e7855afe98b";
+  };
+
+  nativeBuildInputs = [
+    setuptools_scm
+  ];
+
+  propagatedBuildInputs = [ sqlalchemy ] ++ lib.optional (pythonOlder "3.7") typing;
+
+  checkInputs = [ pytestCheckHook psycopg2 pymysql ];
+
+  meta = with lib; {
+    description = "SQLALchemy JSONField implementation for storing dicts as SQL";
+    homepage = "https://github.com/penguinolog/sqlalchemy_jsonfield";
+    changelog = "https://github.com/penguinolog/sqlalchemy_jsonfield/blob/master/CHANGELOG.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17a9808f66c2..47e7dbde4e26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7304,6 +7304,8 @@ in {
 
   SQLAlchemy-ImageAttach = callPackage ../development/python-modules/sqlalchemy-imageattach { };
 
+  sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield { };
+
   sqlalchemy_migrate = callPackage ../development/python-modules/sqlalchemy-migrate { };
 
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
