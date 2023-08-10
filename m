From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python310Packages.umap-learn: relax numba version
Date: Thu, 10 Aug 2023 08:12:36 +0000
Message-ID: <248314.patch.40420c1d3c1f@nixpkgs.nixlore.dev>
In-Reply-To: <248314@nixpkgs.nixlore.dev>
References: <248314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248314/commits/40420c1d3c1f54726b1f50d04377e539eeca4de6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/umap-learn/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 04d3bd6fd9f4..0a7902403d2d 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -8,6 +8,7 @@
 , pynndescent
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , scikit-learn
 , scipy
 , tensorflow
@@ -59,6 +60,16 @@ buildPythonPackage rec {
     })
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    # the version of numba may not be set correctly until the next release, 0.58
+    # see the comment of https://github.com/NixOS/nixpkgs/pull/247678
+    "numba"
+  ];
+
   propagatedBuildInputs = [
     numba
     numpy
@@ -90,6 +101,17 @@ buildPythonPackage rec {
 
     # tensorflow maybe incompatible? https://github.com/lmcinnes/umap/issues/821
     "test_save_load"
+
+    # incompatible with numpy 1.25
+    "test_tsw_spectral_init"
+    # incompatible with scipy 1.11
+    "test_kulsinski"
+    "test_sparse_kulsinski"
+    # incompatible with sklearn 1.3
+    "test_composite_trustworthiness"
+    "test_multi_component_layout"
+    "test_multi_component_layout_precomputed"
+    "test_precomputed_knn_on_iris"
   ];
 
   meta = with lib; {
