From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] testing: timeout long tests
Date: Thu, 08 Oct 2020 05:55:28 +0000
Message-ID: <100007.patch.0c41408c720c@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007/commits/0c41408c720ccc0fb16796abd624d7250c243d2a
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/102724
---
 pkgs/development/python-modules/qiskit-aer/default.nix  | 6 ++++++
 pkgs/development/python-modules/qiskit-aqua/default.nix | 7 ++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index d92e759086de..57d89b557111 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -21,6 +21,7 @@
 , pytestCheckHook
 , ddt
 , fixtures
+, pytest-timeout
 , qiskit-terra
 }:
 
@@ -81,8 +82,13 @@ buildPythonPackage rec {
     pytestCheckHook
     ddt
     fixtures
+    pytest-timeout
     qiskit-terra
   ];
+  pytestFlagsArray = [
+    "--timeout=30"
+    "--durations=10"
+  ];
 
   preCheck = ''
     # Tests include a compiled "circuit" which is auto-built in $HOME
diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
index f3918cddd3b2..11274c525f09 100644
--- a/pkgs/development/python-modules/qiskit-aqua/default.nix
+++ b/pkgs/development/python-modules/qiskit-aqua/default.nix
@@ -28,6 +28,7 @@
   # Check Inputs
 , ddt
 , pytestCheckHook
+, pytest-timeout
 , qiskit-aer
 }:
 
@@ -100,6 +101,7 @@ buildPythonPackage rec {
   checkInputs = [
     pytestCheckHook
     ddt
+    pytest-timeout
     qiskit-aer
   ];
   pythonImportsCheck = [
@@ -110,7 +112,10 @@ buildPythonPackage rec {
     "qiskit.ml"
     "qiskit.optimization"
   ];
-  pytestFlagsArray = lib.optionals (!withPyscf) [
+  pytestFlagsArray = [
+    "--timeout=30"
+    "--durations=10"
+  ] ++ lib.optionals (!withPyscf) [
     "--ignore=test/chemistry/test_qeom_ee.py"
     "--ignore=test/chemistry/test_qeom_vqe.py"
     "--ignore=test/chemistry/test_vqe_uccsd_adapt.py"
