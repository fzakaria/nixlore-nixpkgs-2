From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytorch: nccl with same cuda
Date: Fri, 01 Apr 2022 00:21:59 +0000
Message-ID: <166734.patch.2bfcff960995@nixpkgs.nixlore.dev>
In-Reply-To: <166734@nixpkgs.nixlore.dev>
References: <166734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166734/commits/2bfcff960995ce29520ebd2fe0b8ebff828e4e5b
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0662ef48954d..93ff3668d70e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8365,11 +8365,12 @@ in {
       cudnn = pkgs.cudnn_8_3_cudatoolkit_11;
       cudatoolkit = cudnn.cudatoolkit;
       magma = pkgs.magma.override { inherit cudatoolkit; };
+      nccl = pkgs.nccl.override { inherit cudatoolkit; };
     in
     callPackage ../development/python-modules/pytorch
       {
         cudaSupport = pkgs.config.cudaSupport or false;
-        inherit cudnn cudatoolkit magma;
+        inherit cudnn cudatoolkit magma nccl;
       };
 
   pytorch-bin = callPackage ../development/python-modules/pytorch/bin.nix { };
