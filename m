From: "Sheng Wang" <sheng@a64.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amdgpu: make DC support option less intrusive
Date: Tue, 22 Dec 2020 13:03:45 +0000
Message-ID: <107400.patch.a8a65d89f61a@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400/commits/a8a65d89f61aca751c6ef88ac591f7e40d36307f
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardware.amdgpu.displayCore = "default" will behave exactly like before.
---
 nixos/modules/hardware/video/amdgpu.nix       | 22 +++++++++++--------
 .../linux/kernel/common-config.nix            |  8 +++----
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/hardware/video/amdgpu.nix b/nixos/modules/hardware/video/amdgpu.nix
index e79875e66516..4da3e244ecfb 100644
--- a/nixos/modules/hardware/video/amdgpu.nix
+++ b/nixos/modules/hardware/video/amdgpu.nix
@@ -6,24 +6,28 @@ let
 
   cfg = config.hardware.amdgpu;
 
-  enabled = elem "amdgpu" config.services.xserver.videoDrivers;
-
 in
 {
   options = {
-    hardware.amdgpu.enableDisplayCore = mkOption {
-      default = true;
-      type = types.bool;
+    hardware.amdgpu.displayCore = mkOption {
+      default = "default";
+      type = types.enum [ "default" "disabled" "enabled"];
       description = ''
-        Enable drm display core (DC) support for amdgpu.
-        Depending on hardware setup this may either solve or cause video output problems.
+        This option controls drm display core (DC) support for amdgpu.
+        Depending on hardware setup, it may either solve or cause video output problems.
+
+        Try toggling this option if you encounter black screen during boot or DP/HDMI compatibility issues.
+
+        By <literal>"default"</literal> it uses kernel's default config where DC support for newer family of cards
+        will not be enabled.
       '';
     };
   };
 
   config = {
     boot.blacklistedKernelModules = mkIf (elem "amdgpu" config.services.xserver.videoDrivers) [ "radeon" ];
-    boot.kernel.features.amdgpu_dc = cfg.enableDisplayCore;
+
+    boot.kernel.features.amdgpu_dc_disabled = cfg.displayCore == "disabled";
+    boot.kernel.features.amdgpu_dc_all = cfg.displayCore == "enabled";
   };
 }
-
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 1dabb2ee8311..26605639e87f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -247,10 +247,10 @@ let
       DRM_AMDGPU_CIK = whenAtLeast "4.9" yes;
       # Allow device firmware updates
       DRM_DP_AUX_CHARDEV = whenAtLeast "4.6" yes;
-      # amdgpu display core (DC) support; defaults to yes
-      DRM_AMD_DC = mkIf (!features.amdgpu_dc) (whenAtLeast "4.15" no);
-    } // optionalAttrs (features.amdgpu_dc or false) {
-      # DC support for all chipsets
+      # amdgpu display core (DC) support; enabled by default
+      DRM_AMD_DC = mkIf (features.amdgpu_dc_disabled or false) (whenAtLeast "4.15" no);
+    } // optionalAttrs (features.amdgpu_dc_all or false) {
+      # amdgpu display core (DC) support for all chipsets
       DRM_AMD_DC_DCN1_0 = whenBetween "4.15" "5.6" yes;
       DRM_AMD_DC_PRE_VEGA = whenBetween "4.15" "4.18" yes;
       DRM_AMD_DC_DCN2_0 = whenBetween "5.3" "5.6" yes;
