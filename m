From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.qiskit-ignis: 0.6.0 -> 0.7.0
Date: Wed, 12 Jan 2022 22:04:38 +0000
Message-ID: <154811.patch.22832a319993@nixpkgs.nixlore.dev>
In-Reply-To: <154811@nixpkgs.nixlore.dev>
References: <154811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154811/commits/22832a319993a7a9baaa9efae3e5dad917573a11
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is deprecated as of this release.
---
 pkgs/development/python-modules/qiskit-ignis/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
index f7ebbee39f80..45e5a0ce69dc 100644
--- a/pkgs/development/python-modules/qiskit-ignis/default.nix
+++ b/pkgs/development/python-modules/qiskit-ignis/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "qiskit-ignis";
-  version = "0.6.0";
+  version = "0.7.0";
 
   disabled = pythonOlder "3.6";
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "Qiskit";
     repo = "qiskit-ignis";
     rev = version;
-    hash = "sha256-L5fwCMsN03ojiDvKIyqsGfUnwej1P7bpyHlL6mu7nh0=";
+    sha256 = "sha256-5dsRKsz/nruWKuox/WJBghp2CWSDuYvax+G5ZxjZG4s=";
   };
 
   propagatedBuildInputs = [
@@ -46,7 +46,6 @@ buildPythonPackage rec {
 
   # Tests
   pythonImportsCheck = [ "qiskit.ignis" ];
-  dontUseSetuptoolsCheck = true;
   preCheck = ''
     export HOME=$TMPDIR
   '';
@@ -58,6 +57,9 @@ buildPythonPackage rec {
   ];
   disabledTests = [
     "test_tensored_meas_cal_on_circuit" # Flaky test, occasionally returns result outside bounds
+    # Slow tests
+    "test_graph_construction"
+    "test_rb"
   ] ++ lib.optionals stdenv.isAarch64 [
     "test_fitters" # Fails check that arrays are close. Might be due to aarch64 math issues.
   ];
