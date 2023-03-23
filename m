From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Camelot: Init at 0.11.0
Date: Thu, 23 Mar 2023 11:16:37 +0000
Message-ID: <222708.patch.b14591adf949@nixpkgs.nixlore.dev>
In-Reply-To: <222708@nixpkgs.nixlore.dev>
References: <222708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222708/commits/b14591adf9491d7e72ce1358cda6b6aaf2442431
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed whitespace

removed pytest packages

brought back accidentally deleted pythonOlder input
---
 .../python-modules/camelot/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/camelot/default.nix

diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
new file mode 100644
index 000000000000..2e2f9ef87578
--- /dev/null
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, chardet
+, openpyxl
+, charset-normalizer
+, fetchPypi
+, fetchpatch
+, pythonOlder
+, pandas
+, tabulate
+, click
+, pdfminer
+, pypdf
+, opencv3
+}:
+
+buildPythonPackage rec {
+  pname = "camelot-py";
+  version = "0.11.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-l6fZBtaF5AWaSlSaY646UfCrcqPIJlV/hEPGWhGB3+Y=";
+  };
+
+  propagatedBuildInputs = [
+    charset-normalizer
+    chardet
+    pandas
+    tabulate
+    click
+    pdfminer
+    openpyxl
+    pypdf
+    opencv3
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "camelot"
+  ];
+
+  meta = with lib; {
+    description = "A Python library to extract tabular data from PDFs";
+    homepage = "http://camelot-py.readthedocs.io";
+    changelog = "https://github.com/camelot-dev/camelot/blob/v${version}/HISTORY.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ _2gn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e7f2e055eed..582dbe80b6a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1587,6 +1587,8 @@ self: super: with self; {
 
   canopen = callPackage ../development/python-modules/canopen { };
 
+  camelot = callPackage ../development/python-modules/camelot { };
+
   capstone = callPackage ../development/python-modules/capstone {
     inherit (pkgs) capstone;
   };
