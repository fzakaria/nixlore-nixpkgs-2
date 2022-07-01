From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python310Packages.myst-nb: init at 0.16.0
Date: Fri, 01 Jul 2022 05:28:08 +0000
Message-ID: <179773.patch.543652ab74c0@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/543652ab74c0917576cbdb3eb75d6be12d8469bb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myst-nb/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/myst-nb/default.nix

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
new file mode 100644
index 000000000000..a01df8338693
--- /dev/null
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, flit-core
+, importlib-metadata
+, ipython
+, jupyter-cache
+, nbclient
+, myst-parser
+, nbformat
+, pyyaml
+, sphinx
+, sphinx-togglebutton
+, typing-extensions
+, ipykernel
+}:
+
+buildPythonPackage rec {
+  pname = "myst-nb";
+  version = "0.16.0";
+
+  format = "flit";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9c7ab37929da72f78569a37bcccbc5d49fd679fd7935bf6c9fa36365eb58783a";
+  };
+
+  nativeBuildInputs = [ flit-core ];
+
+  propagatedBuildInputs = [
+    importlib-metadata
+    ipython
+    jupyter-cache
+    nbclient
+    myst-parser
+    nbformat
+    pyyaml
+    sphinx
+    sphinx-togglebutton
+    typing-extensions
+    ipykernel
+  ];
+
+  pythonImportsCheck = [ "myst_nb" ];
+
+  meta = with lib; {
+    description = "A Jupyter Notebook Sphinx reader built on top of the MyST markdown parser";
+    homepage = "https://github.com/executablebooks/myst-nb";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dfbe0144b6c..78c2dcfcc7f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5676,6 +5676,8 @@ in {
 
   mysql-connector = callPackage ../development/python-modules/mysql-connector { };
 
+  myst-nb = callPackage ../development/python-modules/myst-nb { };
+
   myst-parser = callPackage ../development/python-modules/myst-parser { };
 
   nad-receiver = callPackage ../development/python-modules/nad-receiver { };
