From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/system/boot/loader: introduce stub direct boot loader
Date: Sat, 22 Jul 2023 20:41:21 +0000
Message-ID: <244907.patch.cfbf318697b3@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/cfbf318697b3b151b747ea315d6d50a836ed11eb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a stub direct boot loader anytime someone needs to direct boot something, usecase: QEMU framework.
---
 .../system/boot/loader/direct-boot.nix        | 24 +++++++++++++++++++
 nixos/modules/virtualisation/qemu-vm.nix      |  6 +++--
 2 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/direct-boot.nix

diff --git a/nixos/modules/system/boot/loader/direct-boot.nix b/nixos/modules/system/boot/loader/direct-boot.nix
new file mode 100644
index 000000000000..2c33f27cdba6
--- /dev/null
+++ b/nixos/modules/system/boot/loader/direct-boot.nix
@@ -0,0 +1,24 @@
+{ config, lib, utils, ... }:
+
+with lib;
+
+let
+  cfg = config.boot.loader.directBoot;
+in
+{
+  meta = {
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+
+  options.boot.loader.directBoot = utils.mkBootLoaderOption {
+    enable = mkEnableOption (lib.mdDoc "a direct boot 'fake bootloader'");
+  };
+
+  config = mkIf cfg.enable {
+    boot.loader.directBoot = {
+      id = "direct-boot";
+      installHook = "${pkgs.coreutils}/bin/true";
+      supportsInitrdSecrets = mkForce false;
+    };
+  };
+}
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3d7f3ccb62f8..db3dcc17b88f 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1042,11 +1042,13 @@ in
     # FIXME: make a sense of this mess wrt to multiple ESP present in the system, probably use boot.efiSysMountpoint?
     boot.loader.grub.device = mkVMOverride (if cfg.useEFIBoot then "nodev" else cfg.bootLoaderDevice);
     boot.loader.grub.gfxmodeBios = with cfg.resolution; "${toString x}x${toString y}";
+    # This will turn on a stub boot loader
+    # which will turn off the initrd secrets feature
+    # as it cannot work in the absence of a bootloader.
+    boot.loader.directBoot.enable = cfg.directBoot.enable;
 
     boot.initrd.kernelModules = optionals (cfg.useNixStoreImage && !cfg.writableStore) [ "erofs" ];
 
-    boot.loader.supportsInitrdSecrets = mkIf (!cfg.useBootLoader) (mkVMOverride false);
-
     boot.initrd.postMountCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
       ''
         # Mark this as a NixOS machine.
