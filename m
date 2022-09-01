From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 18:03:18 +0000
Message-ID: <189321.patch.1cccf95b61af@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321/commits/1cccf95b61af1fca0cacc216967d58d4761b7f2d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index c51f9c0b214b..bf2b8e25923a 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -37,6 +37,22 @@ in
     ];
 
   options = {
+    hardware.nvidia.cuda.enable = lib.mkOption {
+      type = types.bool;
+      default = enabled;
+      defaultText = literalExpression ''elem "nvidia" config.services.xserver.videoDrivers'';
+      description = lib.mdDoc "Whether to enable cuda.";
+    };
+
+    hardware.nvidia.cuda.package = lib.mkOption {
+      type = types.package;
+      default = pkgs.cudaPackages.cudatoolkit;
+      defaultText = literalExpression "pkgs.cudaPackages.cudatoolkit";
+      description = lib.mdDoc ''
+        Which cuda package to use for system libraries.
+      '';
+    };
+
     hardware.nvidia.powerManagement.enable = mkOption {
       type = types.bool;
       default = false;
@@ -320,7 +336,10 @@ in
     hardware.opengl.extraPackages = [
       nvidia_x11.out
       pkgs.nvidia-vaapi-driver
+    ] ++ lib.optionals cfg.cuda.enable [
+      cfg.cuda.package
     ];
+
     hardware.opengl.extraPackages32 = [
       nvidia_x11.lib32
       pkgs.pkgsi686Linux.nvidia-vaapi-driver
