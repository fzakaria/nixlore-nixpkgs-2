From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pine64: init
Date: Fri, 20 May 2022 23:24:58 +0000
Message-ID: <173819.patch.ce36e29967de@nixpkgs.nixlore.dev>
In-Reply-To: <173819@nixpkgs.nixlore.dev>
References: <173819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173819/commits/ce36e29967de31f3adb59e5f5f87e561189689e6
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/linux-pine64.nix | 30 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-pine64.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-pine64.nix b/pkgs/os-specific/linux/kernel/linux-pine64.nix
new file mode 100644
index 000000000000..193de0164c0d
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-pine64.nix
@@ -0,0 +1,30 @@
+# Kernel for https://wiki.pine64.org/wiki/PinePhone_Pro
+{ lib, stdenv, fetchFromGitLab, fetchpatch, buildLinux, ... } @ args:
+
+buildLinux (args // {
+  version = "5.16.0";
+
+  src = fetchFromGitLab {
+    owner = "pine64-org";
+    repo = "linux";
+    # https://gitlab.com/pine64-org/linux/-/tree/pine64-kernel-ppp-5.16.y
+    rev = "cbaae8db31215ed315a8e3f66a075c278a5777ea";
+    hash = "sha256-w+7MMdGpKs5YpCN6uOCaP0F0GxdiDPiECIm7LLPurGA=";
+  };
+
+  defconfig = "defconfig";
+
+  structuredExtraConfig = with lib.kernel; {
+    # Compilation error.
+    #     gcc: error: unrecognized command line option '-mfloat-abi=softfp'
+    #     gcc: error: unrecognized command line option '-mfpu=neon'
+    FB_SUN5I_EINK = no;
+
+    IP5XXX_POWER = module;
+
+    BATTERY_RK818 = yes;
+    CHARGER_RK818 = yes;
+  };
+
+  kernelPatches = [];
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 8196811a7b2b..ce6303d13904 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -61,6 +61,8 @@ in {
       kernelPatches = linux_4_19.kernelPatches;
     };
 
+    linux_pine64 = callPackage ../os-specific/linux/kernel/linux-pine64.nix {};
+
     linux_rpi1 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
       kernelPatches = with kernelPatches; [
         bridge_stp_helper
