From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pyfume: init at 0.2.25
Date: Mon, 01 May 2023 17:39:59 +0000
Message-ID: <229327.patch.8ae7eef57145@nixpkgs.nixlore.dev>
In-Reply-To: <229327@nixpkgs.nixlore.dev>
References: <229327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229327/commits/8ae7eef571459df734088cba11958adf6055d49b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfume/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfume/default.nix

diff --git a/pkgs/development/python-modules/pyfume/default.nix b/pkgs/development/python-modules/pyfume/default.nix
new file mode 100644
index 000000000000..308f5eeeb529
--- /dev/null
+++ b/pkgs/development/python-modules/pyfume/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fst-pso
+, numpy
+, pandas
+, pythonOlder
+, scipy
+, simpful
+}:
+
+buildPythonPackage rec {
+  pname = "pyfume";
+  version = "0.2.25";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "pyFUME";
+    inherit version;
+    hash = "sha256-uD1IHFyNd9yv3eyHPZ4pg6X2+rLTY5sYsQysuIXbvfA=";
+  };
+
+  propagatedBuildInputs = [
+    fst-pso
+    numpy
+    pandas
+    scipy
+    simpful
+  ];
+
+  # Module has not test
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pyfume"
+  ];
+
+  meta = with lib; {
+    description = "A Python package for fuzzy model estimation";
+    homepage = "https://github.com/CaroFuchs/pyFUME";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f1f14656478..2b23cf7fa866 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8359,6 +8359,8 @@ self: super: with self; {
 
   pyfttt = callPackage ../development/python-modules/pyfttt { };
 
+  pyfume = callPackage ../development/python-modules/pyfume { };
+
   pyfuse3 = callPackage ../development/python-modules/pyfuse3 { };
 
   pyfxa = callPackage ../development/python-modules/pyfxa { };
