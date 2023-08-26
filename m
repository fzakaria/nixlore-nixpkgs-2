From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install fails with aarch64-efi target
Date: Sat, 26 Aug 2023 20:51:15 +0000
Message-ID: <222491.c1694499460@nixpkgs.nixlore.dev>
In-Reply-To: <222491@nixpkgs.nixlore.dev>
References: <222491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222491#issuecomment-1694499460
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However if you are me, and are solely using `boot.loader.grub.mirroredBoots` (instead of `devices`), you are out of luck. I'm not sure what the correct fix here is, but I think the conditional in grub.nix I mention above should be looking at `mirroredBoots`, which gets generated based on `devices` if unset. I might work on a patch for that.

Indeed `devices = ["nodev"]` works. An it's been fixed in unstable by @iliana in #236027, thanks!

For whoever stumbles into this before 23.11 comes out, here is my workaround: https://git.jakstys.lt/motiejus/config/commit/1db9253ae6a42a083254bffc476298b1225ecd71#diff-e8651b14ed2e3c8d0fd93e6ef8e693314a9c478f

Inline:

```patch
diff --git a/modules/base/boot/default.nix b/modules/base/boot/default.nix
index d07d4e0..71e45cd 100644
--- a/modules/base/boot/default.nix
+++ b/modules/base/boot/default.nix
@@ -26,6 +26,11 @@ in {
       description = "Specify boot devices";
       type = types.nonEmptyListOf types.str;
     };
+    forceNoDev2305 = mkOption {
+      description = "https://github.com/NixOS/nixpkgs/issues/222491";
+      type = types.bool;
+      default = false;
+    };
     availableKernelModules = mkOption {
       type = types.nonEmptyListOf types.str;
       default = ["uas" "nvme" "ahci"];
@@ -130,7 +135,10 @@ in {
           generationsDir.copyKernels = true;
           grub = {
             enable = true;
-            devices = map (diskName: cfg.devNodes + diskName) cfg.bootDevices;
+            devices =
+              if cfg.forceNoDev2305
+              then ["nodev"]
+              else map (diskName: cfg.devNodes + diskName) cfg.bootDevices;
             efiInstallAsRemovable = cfg.removableEfi;
             copyKernels = true;
             efiSupport = true;
```
