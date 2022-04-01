From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytorchWithCuda: consistent cuda
Date: Fri, 01 Apr 2022 00:21:58 +0000
Message-ID: <166734.patch.6f56f693c756@nixpkgs.nixlore.dev>
In-Reply-To: <166734@nixpkgs.nixlore.dev>
References: <166734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166734/commits/6f56f693c756db29ffaff654b7c88f118db4c97d
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytorch has been using (through unversioned attributes) cudatoolkit=10.2
and cudnn_7_6_cudatoolkit_10_1; the older 10.1 took priority; pytorch
1.10 requires at least 10.2
---
 pkgs/top-level/python-packages.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8fa9c95307c..0662ef48954d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8360,9 +8360,17 @@ in {
 
   pytools = callPackage ../development/python-modules/pytools { };
 
-  pytorch = callPackage ../development/python-modules/pytorch {
-    cudaSupport = pkgs.config.cudaSupport or false;
-  };
+  pytorch =
+    let
+      cudnn = pkgs.cudnn_8_3_cudatoolkit_11;
+      cudatoolkit = cudnn.cudatoolkit;
+      magma = pkgs.magma.override { inherit cudatoolkit; };
+    in
+    callPackage ../development/python-modules/pytorch
+      {
+        cudaSupport = pkgs.config.cudaSupport or false;
+        inherit cudnn cudatoolkit magma;
+      };
 
   pytorch-bin = callPackage ../development/python-modules/pytorch/bin.nix { };
 
