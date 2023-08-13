From: "Edmund Wu" <22758444+eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] enabled -> enable
Date: Sun, 13 Aug 2023 00:20:19 +0000
Message-ID: <248801.patch.e4ee654f552a@nixpkgs.nixlore.dev>
In-Reply-To: <248801@nixpkgs.nixlore.dev>
References: <248801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248801/commits/e4ee654f552aa9eaa6051581a142b319ecc3ed59
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 116f291e27a4..015f0a4c1f1e 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -24,7 +24,7 @@ in
 {
   options = {
     hardware.nvidia = {
-      enabled = lib.mkOption {
+      enable = lib.mkOption {
         type = lib.types.bool;
         default = false;
         defaultText = lib.literalMD "`true` if NVIDIA support is enabled";
@@ -322,7 +322,7 @@ in
     in
     lib.mkMerge [
       # Common
-      (lib.mkIf cfg.enabled {
+      (lib.mkIf cfg.enable {
         assertions = [
           {
             assertion = !(hasNvidiaVideoDriver && cfg.datacenter.enable);
@@ -690,7 +690,7 @@ in
 
       # Data Center
       (lib.mkIf (cfg.datacenter.enable) {
-        hardware.nvidia.enabled = true;
+        hardware.nvidia.enable = true;
 
         boot.extraModulePackages = [ nvidia_x11.bin ];
 
