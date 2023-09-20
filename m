From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] programs.nix-required-mounts: presets.cuda -> nvidia-gpu
Date: Wed, 20 Sep 2023 04:16:32 +0000
Message-ID: <256230.patch.7418e4fefd62@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/7418e4fefd622eb1d1709353aa842e136896d70f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hopefully clarifies that the preset configures the hook to expose
"nvidia devices", which includse both the userspace driver and the
device nodes.

The derivations  still declare requiredSystemFeatures = [ "cuda" ] to
explicitly indicate they need to use the CUDA functionality and expect a
libcuda.so and a CUDA-capable device. Ideally, we'd also include the
specific CUDA architectures (sm_86, etc) in feature names.

Derivations that use a co-processor but do not care about the vendor or
even the particular interface may ask for the more generic "opengl",
"vulkan", or "gpu" features. It is then responsibility of the host
declaring the support for this feature to ensure the drivers and
hardware are appropriately set up.
---
 .../modules/programs/nix-required-mounts.nix  | 38 +++++++------------
 .../ni/nix-required-mounts/package.nix        | 15 +++++---
 2 files changed, 23 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index c2a81ff03bff..c05c2016a6be 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -31,10 +31,8 @@ let
   ] ++ config.hardware.opengl.extraPackages; # nvidia_x11
 
   defaults = {
-    opengl.onFeatures = package.allowedPatterns.opengl.onFeatures;
-    opengl.paths = package.allowedPatterns.opengl.paths ++ driverPaths;
-    cuda.onFeatures = package.allowedPatterns.cuda.onFeatures;
-    cuda.paths = package.allowedPatterns.cuda.paths ++ driverPaths;
+    nvidia-gpu.onFeatures = package.allowedPatterns.nvidia-gpu.onFeatures;
+    nvidia-gpu.paths = package.allowedPatterns.nvidia-gpu.paths ++ driverPaths;
   };
 in
 {
@@ -42,23 +40,21 @@ in
   options.programs.nix-required-mounts = {
     enable = lib.mkEnableOption
       "Expose extra paths to the sandbox depending on derivations' requiredSystemFeatures";
-    presets.opengl.enable = lib.mkOption {
-      type = lib.types.bool;
-      default = config.hardware.opengl.enable;
-      defaultText = lib.literalExpression "hardware.opengl.enable";
-      description = ''
-        Expose OpenGL drivers to derivations marked with requiredSystemFeatures = [ "opengl" ]
-      '';
-    };
-    presets.cuda.enable = lib.mkEnableOption ''
-      Expose CUDA drivers and GPUs to derivations marked with requiredSystemFeatures = [ "cuda" ]
+    presets.nvidia-gpu.enable = lib.mkEnableOption ''
+      Declare the support for derivations that require an Nvidia GPU to be
+      available, e.g. derivations with `requiredSystemFeatures = [ "cuda" ]`.
+      This mounts the corresponding userspace drivers and device nodes in the
+      sandbox, but only for derivations that request these special features.
+
+      You may extend or override the exposed paths via the
+      `programs.nix-required-mounts.allowedPatterns.nvidia-gpu.paths` option.
     '';
     allowedPatterns = with lib.types;
       lib.mkOption rec {
         type = attrsOf Pattern;
         description =
           "The hook config, describing which paths to mount for which system features";
-        default = { inherit (defaults) opengl; };
+        default = { };
         defaultText = lib.literalExpression ''
           {
             opengl.paths = config.hardware.opengl.extraPackages ++ [
@@ -75,16 +71,10 @@ in
   };
   config = lib.mkIf cfg.enable (lib.mkMerge [
     { nix.settings.pre-build-hook = lib.getExe overridenPackage; }
-    (lib.mkIf cfg.presets.opengl.enable {
-      nix.settings.system-features = [ "opengl" ];
-      programs.nix-required-mounts.allowedPatterns = {
-        inherit (defaults) opengl;
-      };
-    })
-    (lib.mkIf cfg.presets.cuda.enable {
-      nix.settings.system-features = [ "cuda" ];
+    (lib.mkIf cfg.presets.nvidia-gpu.enable {
+      nix.settings.system-features = cfg.allowedPatterns.nvidia-gpu.onFeatures;
       programs.nix-required-mounts.allowedPatterns = {
-        inherit (defaults) cuda;
+        inherit (defaults) nvidia-gpu;
       };
     })
   ]);
diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index c1411a6d2a80..42fa3ff1d90d 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -1,15 +1,18 @@
 { addOpenGLRunpath
 , cmake
 , allowedPatterns ? rec {
-    opengl.onFeatures = [ "opengl" ];
-    opengl.paths = [
+    # This config is just an example.
+    # When the hook observes either of the following requiredSystemFeatures:
+    nvidia-gpu.onFeatures = [ "gpu" "opengl" "vulkan" "cuda" ];
+    # It exposes these paths in the sandbox:
+    nvidia-gpu.paths = [
+      # Note that mounting /run/opengl-driver/lib actually isn't sufficient,
+      # because it's populated with symlinks. One most also mount their
+      # targets, which is what the NixOS module additionaly does.
       addOpenGLRunpath.driverLink
-      "/dev/video*"
       "/dev/dri"
-    ];
-    cuda.onFeatures = [ "cuda" ];
-    cuda.paths = opengl.paths ++ [
       "/dev/nvidia*"
+      "/dev/video*"
     ];
   }
 , buildPackages
