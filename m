From: "Cassandra Comar" <cassandra@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xanmod-kernels: add stableTT variant
Date: Sat, 18 Jun 2022 16:34:46 +0000
Message-ID: <178165.patch.feef91e2d106@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165/commits/feef91e2d106bc201fac374c764683b7945c3147
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the xanmod-tt kernel used to be the default but was removed in #165257.
this commit adds back the xanmod1-tt stable variant as linux_xanmod_tt,
leaving the default linux_xanmod kernel to the base stable variant. note
that the TT scheduler patches have not been made available for the edge
variant upstream so we can't add a matching linux_xanmod_latest_tt
variant.
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                  | 2 ++
 pkgs/top-level/linux-kernels.nix                 | 8 ++++++++
 3 files changed, 17 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 761426da865d..e681144b12b6 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -7,6 +7,12 @@ let
     hash = "sha256-MeH9RUPDiuN22eAZ18v+N3aIT18dQ3FnTkcQV0MjB4k=";
   };
 
+  stableTTVariant = {
+    version = "5.15.47";
+    suffix = "xanmod1-tt";
+    hash = "sha256-/0cfH59Oe62cF92tNNXfKKFnPztY4hjiVbvCth59HJU=";
+  };
+
   edgeVariant = {
     version = "5.18.1";
     suffix = "xanmod1";
@@ -83,5 +89,6 @@ let
 in
 {
   stable = xanmodKernelFor stableVariant;
+  stableTT = xanmodKernelFor stableTTVariant;
   edge = xanmodKernelFor edgeVariant;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d525f2e5da02..54c0e273cbfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23420,6 +23420,8 @@ with pkgs;
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
   linux_xanmod = linuxKernel.kernels.linux_xanmod;
+  linuxPackages_xanmod_tt = linuxKernel.packages.linux_xanmod_tt;
+  linux_xanmod_tt = linuxKernel.kernels.linux_xanmod_tt;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
   linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 232843edf47a..6e73d4b1f8b6 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -225,6 +225,13 @@ in {
       ];
     }).stable;
 
+    linux_xanmod_tt = (xanmodKernels {
+      kernelPatches = [
+        kernelPatches.bridge_stp_helper
+        kernelPatches.request_key_helper
+      ];
+    }).stableTT;
+
     linux_xanmod_latest = (xanmodKernels {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
@@ -561,6 +568,7 @@ in {
     linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
     linux_lqx = recurseIntoAttrs (packagesFor kernels.linux_lqx);
     linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
+    linux_xanmod_tt = recurseIntoAttrs (packagesFor kernels.linux_xanmod_tt);
     linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
 
     hardkernel_4_14 = recurseIntoAttrs (packagesFor kernels.linux_hardkernel_4_14);
