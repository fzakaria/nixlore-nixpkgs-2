From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] linuxKernel.kernels.linux_testing_hdr: 6.0-unstable-2023-03-17
Date: Wed, 08 Feb 2023 17:42:23 +0000
Message-ID: <215343.patch.681e745bdb9e@nixpkgs.nixlore.dev>
In-Reply-To: <215343@nixpkgs.nixlore.dev>
References: <215343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215343/commits/681e745bdb9ec08df90ddccf2bdb83d291d3d4b0
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-testing-hdr.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 pkgs/top-level/linux-kernels.nix              |  8 +++++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-testing-hdr.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-hdr.nix b/pkgs/os-specific/linux/kernel/linux-testing-hdr.nix
new file mode 100644
index 000000000000..9540cbabffe4
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-testing-hdr.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitLab, buildLinux, ... } @ args:
+
+# NOTE: This patched kernel is based upon amd-staging-drm-next
+buildLinux (args // rec {
+  version = "6.0-unstable-2023-01-17";
+  extraMeta.branch = lib.versions.majorMinor version;
+
+  # modDirVersion needs to be x.y.z, will always add .0
+  modDirVersion = "6.0.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "JoshuaAshton";
+    repo = "linux-hdr";
+    rev = "ff57328e57842bb2e0475449fc598ff84e88d55c";
+    hash = "sha256-RS2AMybUw2tqxY3wDs1bWrNsaGeEsiXYLKEoqmgPMu0=";
+  };
+
+  # Never build it on Hydra
+  extraMeta.hydraPlatforms = [];
+
+  # Some unavailable options
+  structuredExtraConfig = with lib.kernel; {
+    ANDROID = lib.mkOverride 60 (option no);
+    DRM_AMD_DC_DCN = lib.mkOverride 60 (option no);
+    DRM_AMD_DC_HDCP = lib.mkOverride 60 (option no);
+    LRU_GEN = lib.mkOverride 60 (option no);
+    LRU_GEN_ENABLED = lib.mkOverride 60 (option no);
+  };
+
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1581b6ec63b8..306f95deb539 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26492,6 +26492,9 @@ with pkgs;
   linuxPackages_testing_bcachefs = linuxKernel.packages.linux_testing_bcachefs;
   linux_testing_bcachefs = linuxKernel.kernels.linux_testing_bcachefs;
 
+  linuxPackages_testing_hdr = linuxKernel.packages.linux_testing_hdr;
+  linux_testing_hdr = linuxKernel.kernels.linux_testing_hdr;
+
   # Realtime kernel
   linuxPackages-rt = linuxKernel.packageAliases.linux_rt_default;
   linuxPackages-rt_latest = linuxKernel.packageAliases.linux_rt_latest;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3754c8a004ab..d21a75379418 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -215,6 +215,13 @@ in {
       kernelPatches = linux_6_1.kernelPatches;
    };
 
+    linux_testing_hdr = callPackage ../os-specific/linux/kernel/linux-testing-hdr.nix {
+      kernelPatches = [
+        kernelPatches.bridge_stp_helper
+        kernelPatches.request_key_helper
+      ];
+    };
+
     linux_hardkernel_4_14 = callPackage ../os-specific/linux/kernel/linux-hardkernel-4.14.nix {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
@@ -592,6 +599,7 @@ in {
     # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
     linux_testing = packagesFor kernels.linux_testing;
     linux_testing_bcachefs = recurseIntoAttrs (packagesFor kernels.linux_testing_bcachefs);
+    linux_testing_hdr = recurseIntoAttrs (packagesFor kernels.linux_testing_hdr);
 
     linux_hardened = recurseIntoAttrs (hardenedPackagesFor packageAliases.linux_default.kernel { });
 
