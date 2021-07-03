From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sat, 03 Jul 2021 04:11:57 +0000
Message-ID: <129072.patch.bf0aecc0b578@nixpkgs.nixlore.dev>
In-Reply-To: <129072@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072/commits/bf0aecc0b5787098640913140ac7d33438ab9df8
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And fix the build.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../datasette-template-sql/default.nix        | 33 +++++++++++++++++++
 .../python-modules/datasette/template-sql.nix | 27 ---------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 34 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/datasette-template-sql/default.nix
 delete mode 100644 pkgs/development/python-modules/datasette/template-sql.nix

diff --git a/pkgs/development/python-modules/datasette-template-sql/default.nix b/pkgs/development/python-modules/datasette-template-sql/default.nix
new file mode 100644
index 000000000000..84c88aea9338
--- /dev/null
+++ b/pkgs/development/python-modules/datasette-template-sql/default.nix
@@ -0,0 +1,33 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, datasette
+, pytestCheckHook
+, pytest-asyncio
+, sqlite-utils
+}:
+
+buildPythonPackage rec {
+  pname = "datasette-template-sql";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = version;
+    sha256 = "1ag5f62y445jscxnklcfd84pjinkknmrpk1kmm2j121p7484hrsn";
+  };
+
+  propagatedBuildInputs = [ datasette ];
+
+  checkInputs = [ pytestCheckHook pytest-asyncio sqlite-utils ];
+
+  pythonImportsCheck = [ "datasette_template_sql" ];
+
+  meta = with lib; {
+    description = "Datasette plugin for executing SQL queries from templates";
+    homepage = "https://datasette.io/plugins/datasette-template-sql";
+    license = licenses.asl20;
+    maintainers = [ maintainers.MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/development/python-modules/datasette/template-sql.nix b/pkgs/development/python-modules/datasette/template-sql.nix
deleted file mode 100644
index 53228a9ec987..000000000000
--- a/pkgs/development/python-modules/datasette/template-sql.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ buildPythonPackage, fetchFromGitHub, lib,
-  datasette, pytestCheckHook, pytest, pytest-asyncio, sqlite-utils }:
-
-buildPythonPackage rec {
-  pname = "datasette-template-sql";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "simonw";
-    repo = pname;
-    rev = version;
-    sha256 = "1ag5f62y445jscxnklcfd84pjinkknmrpk1kmm2j121p7484hrsn";
-  };
-
-  propagatedBuildInputs = [ datasette ];
-
-  checkInputs = [ pytestCheckHook pytest pytest-asyncio sqlite-utils ];
-
-  pythonImportsCheck = [ "datasette_template_sql" ];
-
-  meta = with lib; {
-    description = "Datasette plugin for executing SQL queries from templates";
-    homepage = "https://datasette.io/plugins/datasette-template-sql";
-    license = licenses.asl20;
-    maintainers = [ maintainers.MostAwesomeDude ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e40681e2c57..a5eef79f1e94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1815,7 +1815,7 @@ in {
 
   datasette = callPackage ../development/python-modules/datasette { };
 
-  datasette-template-sql = callPackage ../development/python-modules/datasette/template-sql.nix { };
+  datasette-template-sql = callPackage ../development/python-modules/datasette-template-sql { };
 
   datashader = callPackage ../development/python-modules/datashader {
     dask = self.dask.override { withExtraComplete = true; };
