From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bayesian-optimization: 1.2.0 -> 1.4.3
Date: Sat, 20 May 2023 10:53:05 +0000
Message-ID: <232994.patch.2a8c40ef77d6@nixpkgs.nixlore.dev>
In-Reply-To: <232994@nixpkgs.nixlore.dev>
References: <232994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232994/commits/2a8c40ef77d6178bdf746661d407cf9e038aca36
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bayesian-optimization/BayesianOptimization/compare/1.2.0...v1.4.3
---
 .../bayesian-optimization/default.nix         | 33 +++++--------------
 1 file changed, 9 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index 82b8738285bf..dd320b024962 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -4,46 +4,31 @@
 , fetchFromGitHub
 , scikit-learn
 , scipy
+, colorama
 , pytestCheckHook
-, isPy27
-, fetchpatch
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "bayesian-optimization";
-  version = "1.2.0";
-  disabled = isPy27;
+  version = "1.4.3";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = "fmfn";
+    owner = "bayesian-optimization";
     repo = "BayesianOptimization";
-    rev = version;
-    sha256 = "01mg9npiqh1qmq5ldnbpjmr8qkiw827msiv3crpkhbj4bdzasbfm";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Bp/ZhVSW5lTGwnsd/doOXu++Gxw/51owCfMm96Qmgd4=";
   };
 
   propagatedBuildInputs = [
     scikit-learn
     scipy
-  ];
-
-  patches = [
-    # TypeError with scipy >= 1.8
-    # https://github.com/fmfn/BayesianOptimization/issues/300
-    (fetchpatch {
-      url = "https://github.com/fmfn/BayesianOptimization/commit/b4e09a25842985a4a0acea0c0f5c8789b7be125e.patch";
-      hash = "sha256-PfcifCFd4GRNTA+4+T+6A760QAgyZxhDCTyzNn2crdM=";
-      name = "scipy_18_fix.patch";
-    })
+    colorama
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # New sklearn broke one test
-    # https://github.com/fmfn/BayesianOptimization/issues/243
-    "test_suggest_with_one_observation"
-  ];
-
   pythonImportsCheck = [ "bayes_opt" ];
 
   meta = with lib; {
@@ -51,7 +36,7 @@ buildPythonPackage rec {
     description = ''
       A Python implementation of global optimization with gaussian processes
     '';
-    homepage = "https://github.com/fmfn/BayesianOptimization";
+    homepage = "https://github.com/bayesian-optimization/BayesianOptimization";
     license = licenses.mit;
     maintainers = [ maintainers.juliendehos ];
   };
