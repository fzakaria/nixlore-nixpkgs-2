From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python310Packages.jupyter-cache: init at 0.5.0
Date: Fri, 01 Jul 2022 05:28:06 +0000
Message-ID: <179773.patch.dbdee6040ec3@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/dbdee6040ec38a93cb8bfd43f2fbd674fda2a659
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-cache/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-cache/default.nix

diff --git a/pkgs/development/python-modules/jupyter-cache/default.nix b/pkgs/development/python-modules/jupyter-cache/default.nix
new file mode 100644
index 000000000000..7cf7fab7889d
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-cache/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, attrs
+, click
+, importlib-metadata
+, nbclient
+, nbformat
+, pyyaml
+, sqlalchemy
+, tabulate
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-cache";
+  version = "0.5.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "87408030a4c8c14fe3f8fe62e6ceeb24c84e544c7ced20bfee45968053d07801";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "nbclient>=0.2,<0.6" "nbclient"
+  '';
+
+  propagatedBuildInputs = [
+    attrs
+    click
+    importlib-metadata
+    nbclient
+    nbformat
+    pyyaml
+    sqlalchemy
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "jupyter_cache" ];
+
+  meta = with lib; {
+    description = "A defined interface for working with a cache of jupyter notebooks";
+    homepage = "https://github.com/executablebooks/jupyter-cache";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43dc7df9fb22..59c7de561518 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4611,6 +4611,8 @@ in {
 
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
 
+  jupyter-cache = callPackage ../development/python-modules/jupyter-cache { };
+
   jupyter-client = callPackage ../development/python-modules/jupyter-client { };
 
   jupyter_console = callPackage ../development/python-modules/jupyter_console { };
