From: "Cassandra Comar" <cassandra@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] revert name to tt
Date: Sat, 18 Jun 2022 16:34:49 +0000
Message-ID: <178165.patch.043dce77dca3@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165/commits/043dce77dca3271412f335c38ddbe314c22bdb42
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 pkgs/top-level/all-packages.nix                  | 4 ++--
 pkgs/top-level/linux-kernels.nix                 | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d9f5f4e61840..38de125a53a1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -7,7 +7,7 @@ let
     hash = "sha256-B7WPFY9SnqL3nwNxxXPjxdRAYMT8H5OpwQsZIRm5aD0=";
   };
 
-  devVariant = {
+  ttVariant = {
     version = "5.15.47";
     suffix = "xanmod1-tt";
     hash = "sha256-/0cfH59Oe62cF92tNNXfKKFnPztY4hjiVbvCth59HJU=";
@@ -86,6 +86,6 @@ let
 in
 {
   stable = xanmodKernelFor stableVariant;
-  dev = xanmodKernelFor devVariant;
+  tt = xanmodKernelFor ttVariant;
   edge = xanmodKernelFor edgeVariant;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15110b9a588b..54c0e273cbfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23420,8 +23420,8 @@ with pkgs;
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
   linux_xanmod = linuxKernel.kernels.linux_xanmod;
-  linuxPackages_xanmod_dev = linuxKernel.packages.linux_xanmod_dev;
-  linux_xanmod_dev = linuxKernel.kernels.linux_xanmod_dev;
+  linuxPackages_xanmod_tt = linuxKernel.packages.linux_xanmod_tt;
+  linux_xanmod_tt = linuxKernel.kernels.linux_xanmod_tt;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
   linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 8b266049d6e4..ebdcd3af8c12 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -225,12 +225,12 @@ in {
       ];
     }).stable;
 
-    linux_xanmod_dev = (xanmodKernels {
+    linux_xanmod_tt = (xanmodKernels {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
-    }).dev;
+    }).tt;
 
     linux_xanmod_latest = (xanmodKernels {
       kernelPatches = [
@@ -568,7 +568,7 @@ in {
     linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
     linux_lqx = recurseIntoAttrs (packagesFor kernels.linux_lqx);
     linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
-    linux_xanmod_dev = recurseIntoAttrs (packagesFor kernels.linux_xanmod_dev);
+    linux_xanmod_tt = recurseIntoAttrs (packagesFor kernels.linux_xanmod_tt);
     linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
 
     hardkernel_4_14 = recurseIntoAttrs (packagesFor kernels.linux_hardkernel_4_14);
