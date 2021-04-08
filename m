From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.jupyterlab-widgets: init at 1.0.0
Date: Thu, 08 Apr 2021 16:09:26 +0000
Message-ID: <118825.patch.3f05cbde3d24@nixpkgs.nixlore.dev>
In-Reply-To: <118825@nixpkgs.nixlore.dev>
References: <118825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118825/commits/3f05cbde3d24302688e9e4561c87c9511a9c7491
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyterlab-widgets/default.nix            | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab-widgets/default.nix

diff --git a/pkgs/development/python-modules/jupyterlab-widgets/default.nix b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
new file mode 100644
index 000000000000..a6b1497d757f
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, jupyter-packaging }:
+
+buildPythonPackage rec {
+  pname = "jupyterlab_widgets";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0y7vhhas3qndiypcpcfnhrj9n92v2w4hdc86nn620s9h9nl2j6jw";
+  };
+
+  buildInputs = [ jupyter-packaging ];
+
+  pythonImportsCheck = [ "jupyterlab_widgets" ];
+
+  meta = {
+    description = "Interactive Widgets for the Jupyter Notebook ";
+    homepage = "https://github.com/jupyter-widgets/ipywidgets";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c11dcd085961..c1eab9b07fe0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3609,6 +3609,8 @@ in {
 
   jupyterlab_server = callPackage ../development/python-modules/jupyterlab_server { };
 
+  jupyterlab-widgets = callPackage ../development/python-modules/jupyterlab-widgets { };
+
   jupyter-packaging = callPackage ../development/python-modules/jupyter-packaging { };
 
   jupyter-repo2docker = callPackage ../development/python-modules/jupyter-repo2docker {
