From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] meshio: init at 4.3.0
Date: Sat, 10 Oct 2020 09:12:14 +0000
Message-ID: <100135.patch.e6a87c808245@nixpkgs.nixlore.dev>
In-Reply-To: <100135@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135/commits/e6a87c808245484cdacbb4bf52410e2f1cb98d42
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meshio/add_empty_setup.patch              |  9 +++++++
 .../python-modules/meshio/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshio/add_empty_setup.patch
 create mode 100644 pkgs/development/python-modules/meshio/default.nix

diff --git a/pkgs/development/python-modules/meshio/add_empty_setup.patch b/pkgs/development/python-modules/meshio/add_empty_setup.patch
new file mode 100644
index 000000000000..967c3bcfeb16
--- /dev/null
+++ b/pkgs/development/python-modules/meshio/add_empty_setup.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..b908cbe
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,3 @@
++import setuptools
++
++setuptools.setup()
diff --git a/pkgs/development/python-modules/meshio/default.nix b/pkgs/development/python-modules/meshio/default.nix
new file mode 100644
index 000000000000..d78a90fae683
--- /dev/null
+++ b/pkgs/development/python-modules/meshio/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools, numpy, netcdf4, h5py, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "meshio";
+  version = "4.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1khmyfhkjq19lpcba3bzzish7fpx9z9mi2fw0wgsp7li637cfxcw";
+  };
+
+  propagatedBuildInputs = [ importlib-metadata numpy netcdf4 h5py ];
+
+  patches = [
+    ./add_empty_setup.patch
+  ];
+
+  meta = with lib; {
+    description = "I/O for mesh files";
+    homepage = "https://github.com/nschloe/meshio";
+    license = licenses.mit;
+    maintainers = [ maintainers.wulfsta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c334f9ab1a3b..9211bc7032ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3673,6 +3673,8 @@ in {
 
   mesa = callPackage ../development/python-modules/mesa { };
 
+  meshio = callPackage ../development/python-modules/meshio { };
+
   meshlabxml = callPackage ../development/python-modules/meshlabxml { };
 
   meson = disabledIf (pythonOlder "3.5") (toPythonModule ((pkgs.meson.override { python3 = python; }).overrideAttrs
