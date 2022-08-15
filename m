From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.matplotx: init at 0.3.7
Date: Mon, 15 Aug 2022 08:31:30 +0000
Message-ID: <186765.patch.541b02a1ee0d@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765/commits/541b02a1ee0dbd2cba91eca6b912d712137afd8e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matplotx/default.nix       | 48 +++++++++++++++++++
 .../python-modules/perfplot/default.nix       |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/matplotx/default.nix

diff --git a/pkgs/development/python-modules/matplotx/default.nix b/pkgs/development/python-modules/matplotx/default.nix
new file mode 100644
index 000000000000..d5e7e2fcc30b
--- /dev/null
+++ b/pkgs/development/python-modules/matplotx/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, flit-core
+, matplotlib
+, pytestCheckHook
+, imageio
+, scipy
+, pypng
+, meshzoo
+, networkx
+, scikit-fem
+}:
+
+buildPythonPackage rec {
+  pname = "matplotx";
+  version = "0.3.7";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oAP5ouRjcgztgGL6xUPQCHxsK+7cdQcmeYQcaL2EcaY=";
+  };
+
+  propagatedBuildInputs = [
+    flit-core
+    matplotlib
+    networkx
+    pypng
+    scipy
+  ];
+
+  checkInputs = [
+    imageio
+    meshzoo
+    pytestCheckHook
+    scikit-fem
+  ];
+
+  pythonImportsCheck = [ "matplotx" ];
+
+  meta = with lib; {
+    description = "Useful styles and extensions for Matplotlib";
+    homepage = "https://github.com/nschloe/matplotx";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/python-modules/perfplot/default.nix b/pkgs/development/python-modules/perfplot/default.nix
index 676d41dd1e09..76287fcecad2 100644
--- a/pkgs/development/python-modules/perfplot/default.nix
+++ b/pkgs/development/python-modules/perfplot/default.nix
@@ -10,6 +10,7 @@
 , rich
 , pytestCheckHook
 , pythonOlder
+, matplotx
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     dufte
     matplotlib
+    matplotx
     numpy
     pipdate
     rich
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e7c6ef23b2f..688648580d31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5412,6 +5412,8 @@ in {
 
   matplotlib-inline = callPackage ../development/python-modules/matplotlib-inline { };
 
+  matplotx = callPackage ../development/python-modules/matplotx { };
+
   matrix-api-async = callPackage ../development/python-modules/matrix-api-async { };
 
   matrix-client = callPackage ../development/python-modules/matrix-client { };
