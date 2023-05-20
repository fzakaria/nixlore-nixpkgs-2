From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.py-pdf-parser: init at 0.10.2
Date: Sat, 20 May 2023 19:54:50 +0000
Message-ID: <233084.patch.30ffc49b91eb@nixpkgs.nixlore.dev>
In-Reply-To: <233084@nixpkgs.nixlore.dev>
References: <233084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233084/commits/30ffc49b91eb5c8a9c3cc546933b337e2e4775b0
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-pdf-parser/default.nix  | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-pdf-parser/default.nix

diff --git a/pkgs/development/python-modules/py-pdf-parser/default.nix b/pkgs/development/python-modules/py-pdf-parser/default.nix
new file mode 100644
index 000000000000..b5d9ef6806c3
--- /dev/null
+++ b/pkgs/development/python-modules/py-pdf-parser/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, docopt
+, fetchPypi
+, pdfminer-six
+, pythonOlder
+, pythonRelaxDepsHook
+, setuptools
+, wand
+}:
+
+buildPythonPackage rec {
+  pname = "py-pdf-parser";
+  version = "0.10.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-F12uDAjG9P3eVyaXqVSHNFrEGnOzLlJERDwOiWSq1ZY=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    docopt
+    pdfminer-six
+    wand
+  ];
+
+  pythonRelaxDeps = [
+    "docopt"
+    "pdfminer.six"
+    "wand"
+  ];
+
+  # needs pyvoronoi, which isn't packaged yet
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "py_pdf_parser"
+    "py_pdf_parser.loaders"
+  ];
+
+  meta = with lib; {
+    description = "A tool to help extracting information from structured PDFs";
+    homepage = "https://github.com/jstockwin/py-pdf-parser";
+    changelog = "https://github.com/jstockwin/py-pdf-parser/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0582347de26..ea9b6119e744 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8101,6 +8101,8 @@ self: super: with self; {
 
   py-nightscout = callPackage ../development/python-modules/py-nightscout { };
 
+  py-pdf-parser = callPackage ../development/python-modules/py-pdf-parser { };
+
   py-serializable = callPackage ../development/python-modules/py-serializable { };
 
   py-synologydsm-api = callPackage ../development/python-modules/py-synologydsm-api { };
