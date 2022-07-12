From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.bayesian-optimization: Fix tests
Date: Tue, 12 Jul 2022 10:45:45 +0000
Message-ID: <181205.patch.8d4398c5d612@nixpkgs.nixlore.dev>
In-Reply-To: <181205@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205/commits/8d4398c5d612a7ca444a6a70c3f28765df278b9c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bayesian-optimization/default.nix         | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index ec27aa5e37ae..0c0fc39d99b3 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -4,8 +4,9 @@
 , fetchFromGitHub
 , scikit-learn
 , scipy
-, pytest
+, pytestCheckHook
 , isPy27
+, fetchpatch
 }:
 
 buildPythonPackage rec {
@@ -25,15 +26,29 @@ buildPythonPackage rec {
     scipy
   ];
 
-  checkInputs = [ pytest ];
-  checkPhase = ''
-    # New sklearn broke one test: https://github.com/fmfn/BayesianOptimization/issues/243
-    pytest tests -k "not test_suggest_with_one_observation"
-  '';
+  patches = [
+    # TypeError with scipy >= 1.8
+    # https://github.com/fmfn/BayesianOptimization/issues/300
+    (fetchpatch {
+      url = "https://github.com/fmfn/BayesianOptimization/commit/b4e09a25842985a4a0acea0c0f5c8789b7be125e.patch";
+      sha256 = "sha256-PfcifCFd4GRNTA+4+T+6A760QAgyZxhDCTyzNn2crdM=";
+      name = "scipy_18_fix.patch";
+    })
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # New sklearn broke one test
+    # https://github.com/fmfn/BayesianOptimization/issues/243
+    "test_suggest_with_one_observation"
+  ];
 
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
-    description = "A Python implementation of global optimization with gaussian processes";
+    description = ''
+      A Python implementation of global optimization with gaussian processes
+    '';
     homepage = "https://github.com/fmfn/BayesianOptimization";
     license = licenses.mit;
     maintainers = [ maintainers.juliendehos ];
