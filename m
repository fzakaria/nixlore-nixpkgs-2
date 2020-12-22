From: "Sheng Wang" <sheng@a64.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/amdgpu: add option to enable display core
Date: Tue, 22 Dec 2020 13:03:44 +0000
Message-ID: <107400.patch.19ba8ae25438@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400/commits/19ba8ae254384308105515560d5ac51a4dc68cfc
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add NixOS option hardware.amdgpu.enableDisplayCore that enables display core for all supported chipsets.
Newer gpus might require DC to function normally.
---
 nixos/modules/hardware/video/amdgpu.nix       | 24 +++++++++++++++++--
 .../linux/kernel/common-config.nix            | 10 ++++++++
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/video/amdgpu.nix b/nixos/modules/hardware/video/amdgpu.nix
index 42fc8fa362de..e79875e66516 100644
--- a/nixos/modules/hardware/video/amdgpu.nix
+++ b/nixos/modules/hardware/video/amdgpu.nix
@@ -1,9 +1,29 @@
 { config, lib, ... }:
 
 with lib;
+
+let
+
+  cfg = config.hardware.amdgpu;
+
+  enabled = elem "amdgpu" config.services.xserver.videoDrivers;
+
+in
 {
-  config = mkIf (elem "amdgpu" config.services.xserver.videoDrivers) {
-    boot.blacklistedKernelModules = [ "radeon" ];
+  options = {
+    hardware.amdgpu.enableDisplayCore = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Enable drm display core (DC) support for amdgpu.
+        Depending on hardware setup this may either solve or cause video output problems.
+      '';
+    };
+  };
+
+  config = {
+    boot.blacklistedKernelModules = mkIf (elem "amdgpu" config.services.xserver.videoDrivers) [ "radeon" ];
+    boot.kernel.features.amdgpu_dc = cfg.enableDisplayCore;
   };
 }
 
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 47e49dbe01d7..1dabb2ee8311 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -247,6 +247,16 @@ let
       DRM_AMDGPU_CIK = whenAtLeast "4.9" yes;
       # Allow device firmware updates
       DRM_DP_AUX_CHARDEV = whenAtLeast "4.6" yes;
+      # amdgpu display core (DC) support; defaults to yes
+      DRM_AMD_DC = mkIf (!features.amdgpu_dc) (whenAtLeast "4.15" no);
+    } // optionalAttrs (features.amdgpu_dc or false) {
+      # DC support for all chipsets
+      DRM_AMD_DC_DCN1_0 = whenBetween "4.15" "5.6" yes;
+      DRM_AMD_DC_PRE_VEGA = whenBetween "4.15" "4.18" yes;
+      DRM_AMD_DC_DCN2_0 = whenBetween "5.3" "5.6" yes;
+      DRM_AMD_DC_DCN2_1 = whenBetween "5.4" "5.6" yes;
+      DRM_AMD_DC_DCN3_0 = whenBetween "5.9" "5.11" yes;
+      DRM_AMD_DC_DCN = whenAtLeast "5.6" yes;
     } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
       # Intel GVT-g graphics virtualization supports 64-bit only
       DRM_I915_GVT = whenAtLeast "4.16" yes;
