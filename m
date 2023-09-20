From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] programs.nix-required-mounts: inherit defaults from the package
Date: Wed, 20 Sep 2023 04:16:28 +0000
Message-ID: <256230.patch.50d4382114e5@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/50d4382114e51386fda72c1983ed5c2c62c53ade
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/nix-required-mounts.nix  | 66 ++++++++++---------
 .../ni/nix-required-mounts/package.nix        |  3 +
 2 files changed, 39 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index 72554dbc6cc5..c2a81ff03bff 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -2,33 +2,39 @@
 
 let
   cfg = config.programs.nix-required-mounts;
-  hook =
-    pkgs.nix-required-mounts.override { inherit (cfg) allowedPatterns; };
+  package = pkgs.nix-required-mounts;
+  overridenPackage = package.override { inherit (cfg) allowedPatterns; };
 
-  patternType = with lib.types; submodule ({ config, name, ... }: {
-    options.onFeatures = lib.mkOption {
-      type = listOf str;
-      description = "Which requiredSystemFeatures should trigger relaxation of the sandbox";
-      default = [ name ];
-    };
-    options.paths = lib.mkOption {
-      type = listOf path;
-      description = "A list of glob patterns, indicating which paths to expose to the sandbox";
-    };
-  });
+  Pattern = with lib.types;
+    submodule ({ config, name, ... }: {
+      options.onFeatures = lib.mkOption {
+        type = listOf str;
+        description =
+          "Which requiredSystemFeatures should trigger relaxation of the sandbox";
+        default = [ name ];
+      };
+      options.paths = lib.mkOption {
+        type = listOf path;
+        description =
+          "A list of glob patterns, indicating which paths to expose to the sandbox";
+      };
+    });
 
-  defaults = {
-    opengl.onFeatures = [ "opengl" ];
-    opengl.paths = [
-      "/dev/video*"
-      "/dev/dri"
+  driverPaths = [
+    # symlinks in /run/opengl-driver/lib:
+    pkgs.addOpenGLRunpath.driverLink
+
+    # mesa:
+    config.hardware.opengl.package
 
-      pkgs.addOpenGLRunpath.driverLink
-      # /run/opengl-driver/lib only contains symlinks
-      config.hardware.opengl.package
-    ] ++ config.hardware.opengl.extraPackages;
-    cuda.onFeatures = [ "cuda" ];
-    cuda.paths = defaults.opengl.paths ++ [ "/dev/nvidia*" ];
+    # nvidia_x11, etc:
+  ] ++ config.hardware.opengl.extraPackages; # nvidia_x11
+
+  defaults = {
+    opengl.onFeatures = package.allowedPatterns.opengl.onFeatures;
+    opengl.paths = package.allowedPatterns.opengl.paths ++ driverPaths;
+    cuda.onFeatures = package.allowedPatterns.cuda.onFeatures;
+    cuda.paths = package.allowedPatterns.cuda.paths ++ driverPaths;
   };
 in
 {
@@ -49,8 +55,9 @@ in
     '';
     allowedPatterns = with lib.types;
       lib.mkOption rec {
-        type = attrsOf patternType;
-        description = "The hook config, describing which paths to mount for which system features";
+        type = attrsOf Pattern;
+        description =
+          "The hook config, describing which paths to mount for which system features";
         default = { inherit (defaults) opengl; };
         defaultText = lib.literalExpression ''
           {
@@ -62,13 +69,12 @@ in
             ];
           }
         '';
-        example.require-ipfs = [ "/ipfs" ];
+        example.require-ipfs.paths = [ "/ipfs" ];
+        example.require-ipfs.onFeatures = [ "ifps" ];
       };
   };
   config = lib.mkIf cfg.enable (lib.mkMerge [
-    {
-      nix.settings.pre-build-hook = lib.getExe hook;
-    }
+    { nix.settings.pre-build-hook = lib.getExe overridenPackage; }
     (lib.mkIf cfg.presets.opengl.enable {
       nix.settings.system-features = [ "opengl" ];
       programs.nix-required-mounts.allowedPatterns = {
diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index c8cae067b24d..58db69487a03 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -36,6 +36,9 @@ runCommand pname
     makeWrapper
     python3Packages.wrapPython
   ];
+  passthru = {
+    inherit allowedPatterns;
+  };
   meta.mainProgram = pname;
 } ''
   ${lib.getExe buildPackages.python3.pkgs.flake8} ${./main.py}
