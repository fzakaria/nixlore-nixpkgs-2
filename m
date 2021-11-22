From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.csv-diff: Init at 1.1
Date: Mon, 22 Nov 2021 11:34:00 +0000
Message-ID: <146990.patch.dcd6a48987af@nixpkgs.nixlore.dev>
In-Reply-To: <146990@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990/commits/dcd6a48987af944981056b1b38cf091f75aea082
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csv-diff/default.nix       | 35 +++++++++++++++++++
 .../pytest-pydocstyle/default.nix             |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/csv-diff/default.nix

diff --git a/pkgs/development/python-modules/csv-diff/default.nix b/pkgs/development/python-modules/csv-diff/default.nix
new file mode 100644
index 000000000000..482aa598c59d
--- /dev/null
+++ b/pkgs/development/python-modules/csv-diff/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytest-runner
+, dictdiffer
+, click
+}:
+
+buildPythonPackage rec {
+  pname = "csv-diff";
+  version = "1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1skbaxgn72qlpl8pmmmihpzlb28rvks78wwi9yydhzf6j9wi357z";
+  };
+
+  propagatedBuildInputs = [
+    dictdiffer
+    click
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-runner
+  ];
+
+  meta = with lib; {
+    description = "Tool for viewing the difference between two CSV, TSV or JSON files";
+    homepage = "https://github.com/simonw/csv-diff";
+    license = licenses.asl20;
+    maintainer = with maintainers; [ turion ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-pydocstyle/default.nix b/pkgs/development/python-modules/pytest-pydocstyle/default.nix
index fa6838b60a9b..fa7f5b1b4c68 100644
--- a/pkgs/development/python-modules/pytest-pydocstyle/default.nix
+++ b/pkgs/development/python-modules/pytest-pydocstyle/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage rec {
     description = "pytest plugin to run pydocstyle";
     homepage = "https://github.com/henry0312/pytest-pydocstyle";
     license = licenses.mit;
-    maintainer = with maintainers; [ turion ];
+    maintainers = with maintainers; [ turion ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26f500132c8a..6663fea4f502 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1973,6 +1973,8 @@ in {
 
   csvw = callPackage ../development/python-modules/csvw { };
 
+  csv-diff = callPackage ../development/python-modules/csv-diff { };
+
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
 
   cufflinks = callPackage ../development/python-modules/cufflinks { };
