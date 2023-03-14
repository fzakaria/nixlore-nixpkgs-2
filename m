From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_sunlight: init at 6.1.21
Date: Tue, 14 Mar 2023 08:11:36 +0000
Message-ID: <221129.patch.7380f2c3ce14@nixpkgs.nixlore.dev>
In-Reply-To: <221129@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129/commits/7380f2c3ce147dd5d0dba0ee005b6145becdb99a
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - linux_sunlight: init at 6.1.21
 - variant: lts

Change-Id: Ib0d24dd1821ab8702ab18e0e6366f1f0754db483
Signed-off-by: Ionut Nechita ionut_n2001@yahoo.com
---
 .../linux/kernel/sunlight-kernels.nix         | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 pkgs/top-level/linux-kernels.nix              | 10 +++
 3 files changed, 84 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/sunlight-kernels.nix

diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
new file mode 100644
index 000000000000..74ab91fc55b7
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
@@ -0,0 +1,70 @@
+{ lib, stdenv, fetchFromGitHub, buildLinux, ... } @ args:
+
+let
+  ltsVariant = {
+    version = "6.1.21";
+    hash = "sha256-IiKQxYN73DVHpjDtQ43+wlRFkNDNALAxiZSwvEUfQjI=";
+    variant = "lts";
+  };
+
+  sunlightKernelFor = { version, suffix ? "sunlight1", hash, variant }: buildLinux (args // rec {
+    inherit version;
+    modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
+
+    src = fetchFromGitHub {
+      owner = "sunlightlinux";
+      repo = "linux-sunlight";
+      rev = modDirVersion;
+      inherit hash;
+    };
+
+    structuredExtraConfig = with lib.kernel; {
+      # Expert option for built-in default values.
+      GKI_HACKS_TO_FIX = yes;
+
+      # AMD P-state driver.
+      X86_AMD_PSTATE = lib.mkOverride 60 yes;
+      X86_AMD_PSTATE_UT = no;
+
+      # Google's BBRv2 TCP congestion Control.
+      TCP_CONG_BBR2 = yes;
+      DEFAULT_BBR2 = yes;
+
+      # FQ-PIE Packet Scheduling.
+      NET_SCH_DEFAULT = yes;
+      DEFAULT_FQ_PIE = yes;
+
+      # Futex WAIT_MULTIPLE implementation for Wine / Proton Fsync.
+      FUTEX = yes;
+      FUTEX_PI = yes;
+
+      # WineSync driver for fast kernel-backed Wine.
+      WINESYNC = module;
+
+      # Preemptive Full Tickless Kernel at 833Hz.
+      LATENCYTOP = yes;
+
+      PREEMPT = lib.mkOverride 60 yes;
+      PREEMPT_VOLUNTARY = lib.mkForce no;
+      PREEMPT_NONE = lib.mkForce no;
+
+      # 833 Hz is alternative to 1000 Hz.
+      # Selected value for a balance between latency, performance and low power consumption.
+      HZ = freeform "833";
+      HZ_833 = yes;
+      HZ_1000 = no;
+
+      SCHEDSTATS = lib.mkOverride 60 yes;
+    };
+
+    extraMeta = {
+      branch = lib.versions.majorMinor version;
+      maintainers = with lib.maintainers; [ ionutnechita ];
+      description = "Sunlight Kernel. Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
+      broken = stdenv.isAarch64;
+    };
+  } // (args.argsOverride or { }));
+in
+{
+  lts = sunlightKernelFor ltsVariant;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 032e042e40dd..bf184ea91e4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26684,6 +26684,10 @@ with pkgs;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
   linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
 
+  # Sunlight kernel
+  linuxPackages_sunlight = linuxKernel.packages.linux_sunlight;
+  linux_sunlight = linuxKernel.kernels.linux_sunlight;
+
   linux-doc = callPackage ../os-specific/linux/kernel/htmldocs.nix { };
 
   cryptodev = linuxPackages.cryptodev;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 40a92a957a19..6bdb13856365 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -253,6 +253,15 @@ in {
     linux_xanmod_stable = xanmodKernels.main;
     linux_xanmod_latest = xanmodKernels.main;
 
+    sunlightKernels = callPackage ../os-specific/linux/kernel/sunlight-kernels.nix {
+      kernelPatches = [
+        kernelPatches.bridge_stp_helper
+        kernelPatches.request_key_helper
+      ];
+    };
+
+    linux_sunlight = sunlightKernels.lts;
+
     linux_libre = deblobKernel packageAliases.linux_default.kernel;
 
     linux_latest_libre = deblobKernel packageAliases.linux_latest.kernel;
@@ -616,6 +625,7 @@ in {
     linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
     linux_xanmod_stable = recurseIntoAttrs (packagesFor kernels.linux_xanmod_stable);
     linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
+    linux_sunlight = recurseIntoAttrs (packagesFor kernels.linux_sunlight);
 
     hardkernel_4_14 = recurseIntoAttrs (packagesFor kernels.linux_hardkernel_4_14);
 
