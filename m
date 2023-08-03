From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-learn: fix tests
Date: Thu, 03 Aug 2023 21:09:46 +0000
Message-ID: <247030.patch.1e519e6143ce@nixpkgs.nixlore.dev>
In-Reply-To: <247030@nixpkgs.nixlore.dev>
References: <247030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247030/commits/1e519e6143cec38aa47d3173f79cd69617929015
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Some tests should have been disabled *only* for Darwin, but were
  accidentally disabled for all platforms.
* Re-enabled tests that caused segfaults in previous versions of joblib
  and scikit-learn, but have since been been fixed.
* Disabled some warning-related tests when MKL is the blas provider.
---
 .../python-modules/scikit-learn/default.nix     | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index bd2a9be69b67..13356e69ac0e 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -61,25 +61,22 @@ buildPythonPackage rec {
     # Skip test_feature_importance_regression - does web fetch
     "test_feature_importance_regression"
 
+  ] ++ lib.optionals stdenv.isDarwin [
     # failing on macos
-    "check_regressors_train"
     "check_classifiers_train"
-    "xfail_ignored_in_check_estimator"
-  ] ++ lib.optionals (stdenv.isDarwin) [
+    "check_regressors_train"
     "test_graphical_lasso"
+    "xfail_ignored_in_check_estimator"
+  ] ++ lib.optionals (numpy.blasImplementation == "mkl") [
+    # div-by-0 warnings are apparently not issued with MKL
+    "test_tfidf_no_smoothing"
+    "test_qda_regularization"
   ];
 
   pytestFlagsArray = [
     # verbose build outputs needed to debug hard-to-reproduce hydra failures
     "-v"
     "--pyargs" "sklearn"
-
-    # NuSVC memmap tests causes segmentation faults in certain environments
-    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
-    # (https://github.com/joblib/joblib/issues/563). See also:
-    # https://github.com/scikit-learn/scikit-learn/issues/17582
-    # Since we are overriding '-k' we need to include the 'disabledTests' from above manually.
-    "-k" "'not (NuSVC and memmap) ${toString (lib.forEach disabledTests (t: "and not ${t}"))}'"
   ];
 
   preCheck = ''
