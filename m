From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] python3Packages.myst-nb: init at 0.10.1
Date: Thu, 26 Nov 2020 14:06:12 +0000
Message-ID: <105036.patch.159071e4db88@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/159071e4db88d70b828167f7a7391bc9d609af28
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myst-nb/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/myst-nb/default.nix

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
new file mode 100644
index 000000000000..539966dcd06f
--- /dev/null
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, myst-parser
+, docutils
+, sphinx
+, jupyter-sphinx
+, jupyter-cache
+, ipython
+, nbformat
+, nbconvert
+, ipywidgets
+, pyyaml
+, sphinx-togglebutton
+, importlib-metadata
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "myst-nb";
+  version = "0.10.1";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c803da2cf42bc88182ca129b3e7f3b122899fd263a70dc79be06303bc450d12b";
+  };
+
+  propagatedBuildInputs = [
+    myst-parser
+    docutils
+    sphinx
+    jupyter-sphinx
+    jupyter-cache
+    ipython
+    nbformat
+    nbconvert
+    ipywidgets
+    pyyaml
+    sphinx-togglebutton
+    importlib-metadata
+  ];
+
+  meta = with lib; {
+    description = "A Jupyter Notebook Sphinx reader built on top of the MyST markdown parser";
+    homepage = https://github.com/executablebooks/myst_nb;
+    license = licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9e07ccf3368..2fcb76705699 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3994,6 +3994,8 @@ in {
 
   mysql-connector = callPackage ../development/python-modules/mysql-connector { };
 
+  myst-nb = callPackage ../development/python-modules/myst-nb { };
+
   myst-parser = callPackage ../development/python-modules/myst-parser { };
 
   nagiosplugin = callPackage ../development/python-modules/nagiosplugin { };
