From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggested changes
Date: Wed, 15 Jun 2022 17:43:47 +0000
Message-ID: <177782.patch.89fdc6396517@nixpkgs.nixlore.dev>
In-Reply-To: <177782@nixpkgs.nixlore.dev>
References: <177782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177782/commits/89fdc63965178d266653d087b02b795c9e892246
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgcli/default.nix          | 62 +++++++++++++++++++
 .../tools/database/pgcli/default.nix          | 60 ------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 64 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/pgcli/default.nix
 delete mode 100644 pkgs/development/tools/database/pgcli/default.nix

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
new file mode 100644
index 000000000000..70e52493315e
--- /dev/null
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -0,0 +1,62 @@
+{ lib, stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, cli-helpers
+, click
+, configobj
+, prompt-toolkit
+, psycopg2
+, pygments
+, sqlparse
+, pgspecial
+, setproctitle
+, keyring
+, pendulum
+, pytestCheckHook
+, sshtunnel
+, mock
+}:
+
+# this is a pythonPackage because of the ipython line magics in pgcli.magic
+# integrating with ipython-sql
+buildPythonPackage rec {
+  pname = "pgcli";
+  version = "3.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-8DkwGH4n1g32WMqKBPtgHsXXR2xzXysVQsat7Fysj+I=";
+  };
+
+  propagatedBuildInputs = [
+    cli-helpers
+    click
+    configobj
+    prompt-toolkit
+    psycopg2
+    pygments
+    sqlparse
+    pgspecial
+    setproctitle
+    keyring
+    pendulum
+    sshtunnel
+  ];
+
+  checkInputs = [ pytestCheckHook mock ];
+
+  disabledTests = lib.optionals stdenv.isDarwin [ "test_application_name_db_uri" ];
+
+  meta = with lib; {
+    description = "Command-line interface for PostgreSQL";
+    longDescription = ''
+      Rich command-line interface for PostgreSQL with auto-completion and
+      syntax highlighting.
+    '';
+    homepage = "https://pgcli.com";
+    changelog = "https://github.com/dbcli/pgcli/raw/v${version}/changelog.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dywedir ];
+  };
+}
diff --git a/pkgs/development/tools/database/pgcli/default.nix b/pkgs/development/tools/database/pgcli/default.nix
deleted file mode 100644
index 6b9aeb9d41ed..000000000000
--- a/pkgs/development/tools/database/pgcli/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, stdenv
-, buildPythonPackage
-, fetchPypi
-, isPy3k
-, cli-helpers
-, click
-, configobj
-, prompt-toolkit
-, psycopg2
-, pygments
-, sqlparse
-, pgspecial
-, setproctitle
-, keyring
-, pendulum
-, pytestCheckHook
-, sshtunnel
-, mock
-}:
-
-buildPythonPackage rec {
-  pname = "pgcli";
-  version = "3.4.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-8DkwGH4n1g32WMqKBPtgHsXXR2xzXysVQsat7Fysj+I=";
-  };
-
-  propagatedBuildInputs = [
-    cli-helpers
-    click
-    configobj
-    prompt-toolkit
-    psycopg2
-    pygments
-    sqlparse
-    pgspecial
-    setproctitle
-    keyring
-    pendulum
-    sshtunnel
-  ];
-
-  checkInputs = [ pytestCheckHook mock ];
-
-  disabledTests = lib.optionals stdenv.isDarwin [ "test_application_name_db_uri" ];
-
-  meta = with lib; {
-    description = "Command-line interface for PostgreSQL";
-    longDescription = ''
-      Rich command-line interface for PostgreSQL with auto-completion and
-      syntax highlighting.
-    '';
-    homepage = "https://pgcli.com";
-    changelog = "https://github.com/dbcli/pgcli/raw/v${version}/changelog.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ dywedir ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f7b1251e0a5..677fa5040636 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16049,7 +16049,7 @@ with pkgs;
 
   peg = callPackage ../development/tools/parsing/peg { };
 
-  pgcli = pkgs.python3Packages.pgcli;
+  pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
 
   picotool = callPackage ../development/tools/picotool { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 872a35c0d357..135ba62b8e04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6421,7 +6421,7 @@ in {
 
   pg8000 = callPackage ../development/python-modules/pg8000 { };
 
-  pgcli = callPackage ../development/tools/database/pgcli { };
+  pgcli = callPackage ../development/python-modules/pgcli { };
 
   pglast = callPackage ../development/python-modules/pglast { };
 
