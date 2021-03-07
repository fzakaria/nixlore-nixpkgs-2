From: "NomisIV" <simon@nomisiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Sun, 07 Mar 2021 20:40:51 +0000
Message-ID: <115358.patch.bf88066aec22@nixpkgs.nixlore.dev>
In-Reply-To: <115358@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358/commits/bf88066aec2227635a7e732b93222b1dc9546fd3
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pylint-flask-sqlalchemy/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 ++--
 2 files changed, 39 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix

diff --git a/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix b/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix
new file mode 100644
index 000000000000..e846e4115e9a
--- /dev/null
+++ b/pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix
@@ -0,0 +1,36 @@
+{ buildPythonPackage
+, fetchPypi
+, isPy3k
+, lib
+, pytestCheckHook
+, pylint-plugin-utils
+, flask_sqlalchemy
+}:
+
+buildPythonPackage rec {
+  pname = "pylint-flask-sqlalchemy";
+  version = "0.2.0";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pylint_flask_sqlalchemy";
+    sha256 = "10dam2dm5kvz2wjbsi7zzrm7m7c8y3y3yf6q76xdhrd4l6mmpplf";
+  };
+
+  propagatedBuildInputs = [
+    pylint-plugin-utils
+    flask_sqlalchemy
+  ];
+
+  doCheck = false; # Tests are unfortunately broken
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Pylint plugin for improving code analysis when editing code using Flask-SQLAlchemy";
+    homepage = "https://gitlab.anybox.cloud/rboyer/pylint_flask_sqlalchemy";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ nomisiv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 476f9e89b703..3b9e5557646d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5705,10 +5705,9 @@ in {
 
   pylint-flask = callPackage ../development/python-modules/pylint-flask { };
 
-  pylint = if isPy3k then
-    callPackage ../development/python-modules/pylint { }
-  else
-    callPackage ../development/python-modules/pylint/1.9.nix { };
+  pylint-flask-sqlalchemy = callPackage ../development/python-modules/pylint-flask-sqlalchemy { };
+
+  pylint = callPackage ../development/python-modules/pylint { };
 
   pylint-plugin-utils = callPackage ../development/python-modules/pylint-plugin-utils { };
 
