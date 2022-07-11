From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_enarx: init at 5.19-rc5-enarx-5
Date: Mon, 11 Jul 2022 11:11:41 +0000
Message-ID: <181081.patch.e18e11ff6493@nixpkgs.nixlore.dev>
In-Reply-To: <181081@nixpkgs.nixlore.dev>
References: <181081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181081/commits/e18e11ff6493c2cb978725a77e54ddd5fae79faf
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roman Volosatovs <roman@profian.com>
Signed-off-by: Roman Volosatovs <rvolosatovs@riseup.net>
---
 pkgs/os-specific/linux/kernel/linux-enarx.nix | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 pkgs/top-level/linux-kernels.nix              |  9 +++
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-enarx.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-enarx.nix b/pkgs/os-specific/linux/kernel/linux-enarx.nix
new file mode 100644
index 000000000000..3db824b93406
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-enarx.nix
@@ -0,0 +1,57 @@
+# Adapted from linux-testing
+{ lib, buildLinux, ... } @ args:
+
+with lib;
+
+buildLinux (args // rec {
+  version = "5.19-rc5-enarx-5";
+  modDirVersion = "5.19.0-rc5-next-20220706";
+  extraMeta.branch = lib.versions.majorMinor version;
+  extraMeta.maintainers = with lib.maintainers; [ rvolosatovs ];
+
+  src = builtins.fetchTarball {
+    url = "https://github.com/enarx/linux/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "sha256-MSlkHprFP2HDV/xZxfqYFxXuiclpypq27wKDrbzG6YM=";
+  };
+
+  structuredExtraConfig = with lib.kernel; {
+    "64BIT" = yes;
+    ACPI = yes;
+    AMD_IOMMU_V2 = yes;
+    AMD_MEM_ENCRYPT = yes;
+    CRYPTO = yes;
+    CRYPTO_DEV_CCP = yes;
+    CRYPTO_DEV_CCP_CRYPTO = module;
+    CRYPTO_DEV_CCP_DD = module;
+    CRYPTO_DEV_SP_CCP = yes;
+    CRYPTO_DEV_SP_PSP = yes;
+    DMADEVICES = yes;
+    GART_IOMMU = yes;
+    HIGH_RES_TIMERS = yes;
+    INIT_ON_ALLOC_DEFAULT_ON = yes;
+    INTEGRITY_ASYMMETRIC_KEYS = yes;
+    INTEGRITY_SIGNATURE = yes;
+    INTEL_IOMMU_SVM = yes;
+    INTEL_TURBO_MAX_3 = yes;
+    INTEL_TXT = yes;
+    IOMMU_HELPER = yes;
+    IOMMU_SVA = yes;
+    KVM = yes;
+    KVM_AMD = module;
+    KVM_AMD_SEV = yes;
+    KVM_INTEL = module;
+    MEMORY_FAILURE = yes;
+    MODVERSIONS = yes;
+    PACKET = yes;
+    PCI = yes;
+    RETPOLINE = yes;
+    SECURITY_DMESG_RESTRICT = yes;
+    SECURITY_NETWORK_XFRM=yes;
+    SEV_GUEST = yes;
+    VIRTUALIZATION = yes;
+    X86_CPU_RESCTRL = yes;
+    X86_MCE = yes;
+    X86_SGX = yes;
+    X86_SGX_KVM = yes;
+  };
+ } // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de5b09bd0397..5ec8f81711ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23722,6 +23722,9 @@ with pkgs;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
   linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
 
+  # Enarx kernel
+  linuxPackages_enarx = linuxKernel.packages.linux_enarx;
+
   linux-doc = callPackage ../os-specific/linux/kernel/htmldocs.nix { };
 
   cryptodev = linuxKernel.packages.linux_4_9.cryptodev;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a7376042a6e5..24f02cac4bbc 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -218,6 +218,13 @@ in {
       ];
     }).lqx;
 
+    linux_enarx = callPackage ../os-specific/linux/kernel/linux-enarx.nix {
+      kernelPatches = [
+        kernelPatches.bridge_stp_helper
+        kernelPatches.request_key_helper
+      ];
+    };
+
     # This contains both the STABLE and EDGE variants of the XanMod kernel
     xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix;
 
@@ -566,6 +573,8 @@ in {
     linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
     linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
 
+    linux_enarx = recurseIntoAttrs (packagesFor kernels.linux_enarx);
+
     hardkernel_4_14 = recurseIntoAttrs (packagesFor kernels.linux_hardkernel_4_14);
 
     linux_libre = recurseIntoAttrs (packagesFor kernels.linux_libre);
