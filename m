From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyth3Packages.cupy: fix broken
Date: Tue, 29 Mar 2022 16:01:31 +0000
Message-ID: <166276.patch.93efd5fc3527@nixpkgs.nixlore.dev>
In-Reply-To: <166276@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276/commits/93efd5fc35277d8337c883bf82c4c5a186f0a280
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 1 +
 pkgs/top-level/python-packages.nix | 8 ++++----
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92494df12f56..bfcf4390c4aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8201,6 +8201,7 @@ with pkgs;
   nccl = callPackage ../development/libraries/science/math/nccl { };
   nccl_cudatoolkit_10 = nccl.override { cudatoolkit = cudatoolkit_10; };
   nccl_cudatoolkit_11 = nccl.override { cudatoolkit = cudatoolkit_11; };
+  nccl_cudatoolkit_11_4 = nccl.override { cudatoolkit = cudatoolkit_11_4; };
 
   ndjbdns = callPackage ../tools/networking/ndjbdns { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dae694ebd80..2ef7620b530d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1956,10 +1956,10 @@ in {
   cufflinks = callPackage ../development/python-modules/cufflinks { };
 
   cupy = callPackage ../development/python-modules/cupy {
-    cudatoolkit = pkgs.cudatoolkit_11;
-    cudnn = pkgs.cudnn_8_1_cudatoolkit_11;
-    nccl = pkgs.nccl_cudatoolkit_11;
-    cutensor = pkgs.cutensor_cudatoolkit_11;
+    cudatoolkit = pkgs.cudatoolkit_11_4;
+    cudnn = pkgs.cudnn_8_3_cudatoolkit_11_4;
+    nccl = pkgs.nccl_cudatoolkit_11_4;
+    cutensor = pkgs.cutensor_cudatoolkit_11_4;
   };
 
   curio = callPackage ../development/python-modules/curio { };
