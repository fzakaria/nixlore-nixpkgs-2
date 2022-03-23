From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Revert "python3Packages.scikit-learn: disable more tests"
Date: Wed, 23 Mar 2022 08:21:04 +0000
Message-ID: <165406.patch.0f446086d17f@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406/commits/0f446086d17fbfc22f78d0f825b7313ec6f210f7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6cc7b4715feb572f53b37efef5abb6e35d256a76.

Disabling these tests hides crashing issues that are encountered in the
test suite. They are ultimately caused by an update to numpy>=1.22.0
that was reverted so that these tests can be reenabled.
---
 .../python-modules/scikit-learn/default.nix    | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index fe5dba105110..7e2096c9b9ba 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -65,22 +65,6 @@ buildPythonPackage rec {
     "check_regressors_train"
     "check_classifiers_train"
     "xfail_ignored_in_check_estimator"
-
-    # failing on x86_64-linux
-    "test_kernel_pca_consistent_transform"
-    "test_kernel_pca_raise_not_fitted_error"
-    "test_32_64_decomposition_shape"
-    "test_randomized_eigsh_reconst_low_rank"
-    "test_randomized_svd_low_rank_with_noise"
-
-    "test_row_norms"
-    "test_randomized_svd_infinite_rank"
-    "test_randomized_svd_transpose_consistency"
-    "test_randomized_svd_sparse_warnings"
-    "test_randomized_svd_sign_flip"
-    "test_incremental_weighted_mean_and_variance_ignore_nan"
-    "test_randomized_svd_infinite_rank"
-    "test_randomized_eigsh_compared_to_others"
   ];
 
   pytestFlagsArray = [
@@ -93,7 +77,7 @@ buildPythonPackage rec {
     # (https://github.com/joblib/joblib/issues/563). See also:
     # https://github.com/scikit-learn/scikit-learn/issues/17582
     # Since we are overriding '-k' we need to include the 'disabledTests' from above manually.
-    "-k" "'not (NuSVC and memmap) and not KernelPCA ${toString (lib.forEach disabledTests (t: "and not ${t}"))}'"
+    "-k" "'not (NuSVC and memmap) ${toString (lib.forEach disabledTests (t: "and not ${t}"))}'"
 
     "-n" "$NIX_BUILD_CORES"
   ];
