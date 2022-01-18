From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable SimpleDRM in the kernel config
Date: Tue, 18 Jan 2022 22:30:24 +0000
Message-ID: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is more a feature request, but I can't find a template to ask a feature change in build configuration for a package.
There's a new DRM driver in the kernel that replaces the framebuffer in case there's no vendor-provided driver. I was about to create a PR, but then I found a comment in common-config.nix that I should test my change by building kernels, this is not I can do though, so I create this issue and kindly ask to test this and apply if possible.
```diff
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 93c6b390eb2..4fc63580fa0 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -237,7 +237,8 @@ let
 
     fb = {
       FB                  = yes;
-      FB_EFI              = yes;
+      FB_SIMPLE           = whenAtLeast "5.15" no;
+      FB_EFI              = mkMerge [ (whenOlder "5.15" yes) (whenAtLeast "5.15" no) ];
       FB_NVIDIA_I2C       = yes; # Enable DDC Support
       FB_RIVA_I2C         = yes;
       FB_ATY_CT           = yes; # Mach64 CT/VT/GT/LT (incl. 3D RAGE) support
@@ -252,11 +253,12 @@ let
       FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER = whenAtLeast "4.19" yes;
       FRAMEBUFFER_CONSOLE_ROTATION = yes;
       FB_GEODE            = mkIf (stdenv.hostPlatform.system == "i686-linux") yes;
-      # On 5.14 this conflicts with FB_SIMPLE.
-      DRM_SIMPLEDRM = whenAtLeast "5.14" no;
+      SYSFB_SIMPLEFB      = whenAtLeast "5.15" yes;
     };
 
     video = {
+      DRM                    = whenAtLeast "5.15" yes;
+      DRM_SIMPLEDRM          = mkMerge [ (whenBetween "5.14" "5.15" no) (whenAtLeast "5.15" yes) ];
       # Allow specifying custom EDID on the kernel command line
       DRM_LOAD_EDID_FIRMWARE = yes;
       VGA_SWITCHEROO         = yes; # Hybrid graphics support
@@ -926,7 +928,8 @@ let
       # Many ARM SBCs hand off a pre-configured framebuffer.
       # This always can can be replaced by the actual native driver.
       # Keeping it a built-in ensures it will be used if possible.
-      FB_SIMPLE = yes;
+      # Since 5.15, SimpleDRM replaces the simple framebuffer.
+      FB_SIMPLE = whenOlder "5.15" yes;
 
     } // optionalAttrs (versionAtLeast version "5.4" && (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux")) {
       # Required for various hardware features on Chrome OS devices
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot the system

### Expected behavior
SimpleDRM is active in the kernel and used rather than old framebuffer drivers

### Notify maintainers
@TredwellGit @ma27 @nequissimus @alyssais

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155533
