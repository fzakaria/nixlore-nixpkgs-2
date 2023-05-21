From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PythonPackages.randomgen: init at 1.23.1
Date: Sun, 21 May 2023 08:00:57 +0000
Message-ID: <233173.patch.dad9acce8a4b@nixpkgs.nixlore.dev>
In-Reply-To: <233173@nixpkgs.nixlore.dev>
References: <233173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233173/commits/dad9acce8a4bacad6c75fc5f3bcbf360a67609c5
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/randomgen/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/randomgen/default.nix

diff --git a/pkgs/development/python-modules/randomgen/default.nix b/pkgs/development/python-modules/randomgen/default.nix
new file mode 100644
index 000000000000..1a041e2ce33d
--- /dev/null
+++ b/pkgs/development/python-modules/randomgen/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cython
+, numpy
+, packaging
+, setuptools
+, setuptools-scm
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "randomgen";
+  version = "1.23.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gmMZ6Pz0YppGCvDIZJ32XFXYi8OEzN5B90hekqKuwXw=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    numpy
+    packaging
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    cython
+    numpy
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "randomgen" ];
+
+  meta = with lib; {
+    description = "Random generator supporting multiple PRNGs";
+    homepage = "https://pypi.org/project/randomgen";
+    license = licenses.ncsa;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebccdd17911c..27447b080552 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10290,6 +10290,8 @@ self: super: with self; {
 
   random2 = callPackage ../development/python-modules/random2 { };
 
+  randomgen = callPackage ../development/python-modules/randomgen { };
+
   range-typed-integers = callPackage ../development/python-modules/range-typed-integers { };
 
   rangehttpserver = callPackage ../development/python-modules/rangehttpserver { };
