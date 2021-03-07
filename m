From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/79] pythonPackages.qiskit-aqua: switch to disabledTestPaths, cleanup
Date: Sun, 07 Mar 2021 21:01:46 +0000
Message-ID: <115365.patch.351b2faf9bd7@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/351b2faf9bd7a9f31e3446c780700bee0f1ad1ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-aqua/default.nix    | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
index 0e6e8e25b538..e26af51f0782 100644
--- a/pkgs/development/python-modules/qiskit-aqua/default.nix
+++ b/pkgs/development/python-modules/qiskit-aqua/default.nix
@@ -24,7 +24,7 @@
 , withScikitQuant ? false
 , scikit-quant ? null
 , withCplex ? false
-, cplex ? null
+, cplex
   # Check Inputs
 , ddt
 , pytestCheckHook
@@ -91,7 +91,10 @@ buildPythonPackage rec {
       >> qiskit/optimization/__init__.py
   '';
 
-  postInstall = "rm -rf $out/${python.sitePackages}/docs";  # Remove docs dir b/c it can cause conflicts.
+  # Remove docs dir b/c it can cause conflicts.
+  postInstall = ''
+    rm -r $out/${python.sitePackages}/docs
+  '';
 
   checkInputs = [
     pytestCheckHook
@@ -99,6 +102,7 @@ buildPythonPackage rec {
     pytest-timeout
     qiskit-aer
   ];
+
   pythonImportsCheck = [
     "qiskit.aqua"
     "qiskit.aqua.algorithms"
@@ -107,15 +111,19 @@ buildPythonPackage rec {
     "qiskit.ml"
     "qiskit.optimization"
   ];
+
   pytestFlagsArray = [
     "--timeout=30"
     "--durations=10"
-  ] ++ lib.optionals (!withPyscf) [
-    "--ignore=test/chemistry/test_qeom_ee.py"
-    "--ignore=test/chemistry/test_qeom_vqe.py"
-    "--ignore=test/chemistry/test_vqe_uccsd_adapt.py"
-    "--ignore=test/chemistry/test_bopes_sampler.py"
   ];
+
+  disabledTestPaths = lib.optionals (!withPyscf) [
+    "test/chemistry/test_qeom_ee.py"
+    "test/chemistry/test_qeom_vqe.py"
+    "test/chemistry/test_vqe_uccsd_adapt.py"
+    "test/chemistry/test_bopes_sampler.py"
+  ];
+
   disabledTests = [
     # Disabled due to missing pyscf
     "test_validate" # test/chemistry/test_inputparser.py
