From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] python3Packages.jupyter-book: init at 0.8.3
Date: Thu, 26 Nov 2020 14:06:14 +0000
Message-ID: <105036.patch.a2711971bc42@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/a2711971bc4258c3bd44a7191e9c8bd8fa03af16
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-book/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-book/default.nix

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
new file mode 100644
index 000000000000..4fc20a739c04
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyyaml
+, docutils
+, sphinx
+, myst-nb
+, click
+, setuptools
+, nbformat
+, nbconvert
+, jsonschema
+, sphinx-togglebutton
+, sphinx-copybutton
+, sphinx-comments
+, sphinxcontrib-bibtex
+, sphinx-book-theme
+, sphinx-thebe
+, sphinx-panels
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-book";
+  version = "0.8.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5a09311101e0cb2712ee97748f0bead732c7f6128831f68a0751700cd8467f41";
+  };
+
+  propagatedBuildInputs = [
+    pyyaml
+    docutils
+    sphinx
+    myst-nb
+    click
+    setuptools
+    nbformat
+    nbconvert
+    jsonschema
+    sphinx-togglebutton
+    sphinx-copybutton
+    sphinx-comments
+    sphinxcontrib-bibtex
+    sphinx-book-theme
+    sphinx-thebe
+    sphinx-panels
+  ];
+
+  disabled = pythonOlder "3.6";
+
+  meta = {
+    description = "Create an online book with Jupyter Notebooks";
+    license = lib.licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dc9661ef6f5..6044d88d9f9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3198,6 +3198,8 @@ in {
 
   jupyter = callPackage ../development/python-modules/jupyter { };
 
+  jupyter-book = callPackage ../development/python-modules/jupyter-book { };
+
   jupyter-cache = callPackage ../development/python-modules/jupyter-cache { };
 
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
