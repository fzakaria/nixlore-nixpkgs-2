From: "WhiteBlackGoose" <wbg@angouri.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyterthemes: init at 0.20.0
Date: Tue, 21 Feb 2023 06:14:24 +0000
Message-ID: <217441.patch.aa3072f20ebf@nixpkgs.nixlore.dev>
In-Reply-To: <217441@nixpkgs.nixlore.dev>
References: <217441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217441/commits/aa3072f20ebfdb73c8ebf4afbf72206b03edfee7
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lily Foster <lily@lily.flowers>
---
 .../python-modules/jupyterthemes/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterthemes/default.nix

diff --git a/pkgs/development/python-modules/jupyterthemes/default.nix b/pkgs/development/python-modules/jupyterthemes/default.nix
new file mode 100644
index 000000000000..6b37a797becd
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterthemes/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, matplotlib
+, jupyter-core
+, lesscpy
+, notebook
+}:
+
+
+buildPythonPackage rec {
+  pname = "jupyterthemes";
+  version = "0.20.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Ko68DISyEquZufF1f8BYKj9Tkw06dbJJLZGnyLNqtB4=";
+  };
+
+  propagatedBuildInputs = [
+    matplotlib
+    jupyter-core
+    lesscpy
+    notebook
+  ];
+
+  pythonImportsCheck = [ "jupyterthemes" ];
+
+  meta = {
+    description = "Custom Jupyter Notebook Themes";
+    homepage = "https://github.com/dunovank/jupyter-themes";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ WhiteBlackGoose ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f2bf763b3ed..cf2a7ad4032c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5253,6 +5253,8 @@ self: super: with self; {
 
   jupytext = callPackage ../development/python-modules/jupytext { };
 
+  jupyterthemes = callPackage ../development/python-modules/jupyterthemes { };
+
   justbackoff = callPackage ../development/python-modules/justbackoff { };
 
   justbases = callPackage ../development/python-modules/justbases { };
