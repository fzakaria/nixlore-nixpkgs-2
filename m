From: "Cassandra Comar" <cassandra@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xanmod-kernels: rename TT to devVariant
Date: Sat, 18 Jun 2022 16:34:47 +0000
Message-ID: <178165.patch.eb97ce3983e9@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165/commits/eb97ce3983e94af7eae0975a221d17d41dc8bc57
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 pkgs/top-level/all-packages.nix                  | 4 ++--
 pkgs/top-level/linux-kernels.nix                 | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index e681144b12b6..90136f252405 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -7,7 +7,7 @@ let
     hash = "sha256-MeH9RUPDiuN22eAZ18v+N3aIT18dQ3FnTkcQV0MjB4k=";
   };
 
-  stableTTVariant = {
+  devVariant = {
     version = "5.15.47";
     suffix = "xanmod1-tt";
     hash = "sha256-/0cfH59Oe62cF92tNNXfKKFnPztY4hjiVbvCth59HJU=";
@@ -89,6 +89,6 @@ let
 in
 {
   stable = xanmodKernelFor stableVariant;
-  stableTT = xanmodKernelFor stableTTVariant;
+  dev = xanmodKernelFor devVariant;
   edge = xanmodKernelFor edgeVariant;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54c0e273cbfa..15110b9a588b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23420,8 +23420,8 @@ with pkgs;
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
   linux_xanmod = linuxKernel.kernels.linux_xanmod;
-  linuxPackages_xanmod_tt = linuxKernel.packages.linux_xanmod_tt;
-  linux_xanmod_tt = linuxKernel.kernels.linux_xanmod_tt;
+  linuxPackages_xanmod_dev = linuxKernel.packages.linux_xanmod_dev;
+  linux_xanmod_dev = linuxKernel.kernels.linux_xanmod_dev;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
   linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 6e73d4b1f8b6..8b266049d6e4 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -225,12 +225,12 @@ in {
       ];
     }).stable;
 
-    linux_xanmod_tt = (xanmodKernels {
+    linux_xanmod_dev = (xanmodKernels {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
-    }).stableTT;
+    }).dev;
 
     linux_xanmod_latest = (xanmodKernels {
       kernelPatches = [
@@ -568,7 +568,7 @@ in {
     linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
     linux_lqx = recurseIntoAttrs (packagesFor kernels.linux_lqx);
     linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
-    linux_xanmod_tt = recurseIntoAttrs (packagesFor kernels.linux_xanmod_tt);
+    linux_xanmod_dev = recurseIntoAttrs (packagesFor kernels.linux_xanmod_dev);
     linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
 
     hardkernel_4_14 = recurseIntoAttrs (packagesFor kernels.linux_hardkernel_4_14);
