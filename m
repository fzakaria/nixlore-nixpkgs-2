From: "Michael Del Casino" <64436441+asm-volatile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CUDA Toolkit 11.1.1 for 455.83 Driver in 20.0.9
Date: Wed, 30 Dec 2020 23:48:37 +0000
Message-ID: <108000.patch.cf81348264b3@nixpkgs.nixlore.dev>
In-Reply-To: <108000@nixpkgs.nixlore.dev>
References: <108000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108000/commits/cf81348264b3de6cc45cecac8455ca57e4365c26
X-GitHub-Login: asm-volatile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.0.9's default NVIDIA video driver version is 455.38, which supports CUDA 11.1.1.

**Things to note:**
- [ ] Users with nvtop installed may need to upgrade their nvtop installation due to caching behavior
---
 pkgs/development/compilers/cudatoolkit/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index cd4af47a21e3..b22d2b286713 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -145,6 +145,14 @@ in rec {
 
     gcc = gcc9;
   };
+  
+  cudatoolkit_11_1 = common {
+    version = "11.1.1";
+    url = "https://developer.download.nvidia.com/compute/cuda/11.1.1/local_installers/cuda_11.1.1_455.32.00_linux.run";
+    sha256 = "13yxv2fgvdnqqbwh1zb80x4xhyfkbajfkwyfpdg9493010kngbiy";
+    
+    gcc = gcc9;
+  };
 
-  cudatoolkit_11 = cudatoolkit_11_0;
+  cudatoolkit_11 = cudatoolkit_11_1;
 }
