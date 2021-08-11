From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod-rt: init at 5.13.1
Date: Wed, 11 Aug 2021 14:21:51 +0000
Message-ID: <133511.patch.52258d54114a@nixpkgs.nixlore.dev>
In-Reply-To: <133511@nixpkgs.nixlore.dev>
References: <133511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133511/commits/52258d54114ae0dfdda78b14bef6828998805534
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/linux-xanmod.nix | 23 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  3 +++
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
index ef406ab90c28..57f240036229 100644
--- a/pkgs/os-specific/linux/kernel/linux-xanmod.nix
+++ b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
@@ -1,9 +1,9 @@
-{ lib, stdenv, buildLinux, fetchFromGitHub, ... } @ args:
+{ lib, stdenv, buildLinux, fetchFromGitHub, realtime ? false, ... } @ args:
 
 let
-  version = "5.13.12";
+  version = if !realtime then "5.13.12" else "5.13.1";
   release = "1";
-  suffix = "xanmod${release}-cacule";
+  suffix = if !realtime then "xanmod${release}-cacule" else "rt${release}-xanmod${release}";
 in
 buildLinux (args // rec {
   inherit version;
@@ -13,15 +13,21 @@ buildLinux (args // rec {
     owner = "xanmod";
     repo = "linux";
     rev = modDirVersion;
-    sha256 = "sha256-cuZ8o0Ogi2dg4kVoFv4aqThRPDVI271i+DVw5Z4R7Kg=";
+    sha256 =
+      if !realtime
+      then "sha256-cuZ8o0Ogi2dg4kVoFv4aqThRPDVI271i+DVw5Z4R7Kg="
+      else "sha256-VSeeGe9D4/nX3cs7mvv70v1I0PN2QHMpaVgR5XuuqKY=";
   };
 
   structuredExtraConfig = with lib.kernel; {
     # Preemptive Full Tickless Kernel at 500Hz
+    EXPERT = if realtime then yes else no;
     PREEMPT_VOLUNTARY = lib.mkForce no;
-    PREEMPT = lib.mkForce yes;
+    PREEMPT = if !realtime then (lib.mkForce yes) else no;
+    PREEMPT_RT = if realtime then yes else no;
     NO_HZ_FULL = yes;
     HZ_500 = yes;
+    RT_GROUP_SCHED = lib.mkForce (option no);
 
     # Google's Multigenerational LRU Framework
     LRU_GEN = yes;
@@ -53,9 +59,10 @@ buildLinux (args // rec {
   };
 
   extraMeta = {
-    branch = "5.13-cacule";
-    maintainers = with lib.maintainers; [ fortuneteller2k lovesegfault ];
-    description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
+    branch = if !realtime then "5.13-cacule" else "5.13-rt";
+    maintainers = with lib.maintainers; [ fortuneteller2k ] ++ lib.optional (!realtime) lovesegfault;
+    description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience"
+      + lib.strings.optionalString realtime " (realtime version)";
     broken = stdenv.isAarch64;
   };
 } // (args.argsOverride or { }))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6b221e4c0fb..ddd4d73b9235 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21272,6 +21272,8 @@ with pkgs;
     ];
   };
 
+  linux_xanmod-rt = linux_xanmod.override { rt = true; };
+
   /*  Linux kernel modules are inherently tied to a specific kernel.  So
       rather than provide specific instances of those packages for a
       specific kernel, we have a function that builds those packages
@@ -21607,6 +21609,7 @@ with pkgs;
 
   # XanMod kernel
   linuxPackages_xanmod = recurseIntoAttrs (linuxPackagesFor pkgs.linux_xanmod);
+  linuxPackages_xanmod_rt = recurseIntoAttrs (linuxPackagesFor pkgs.linux_xanmod-rt);
 
   # A function to build a manually-configured kernel
   linuxManualConfig = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
