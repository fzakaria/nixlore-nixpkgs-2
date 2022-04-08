From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] openstack-config: enable tty1
Date: Fri, 08 Apr 2022 17:22:09 +0000
Message-ID: <167902.patch.0a086bf7bf88@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/0a086bf7bf88d617f0cb126f8119e9e57b77af45
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be the "default" console for openstack, but my evidence is experience on just one provider.
---
 nixos/modules/virtualisation/openstack-config.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index 0b392cca68e1..c5c832fb8105 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -13,7 +13,10 @@ in
     ../profiles/qemu-guest.nix
 
     # Note: While we do use the headless profile, we also explicitly
-    # turn on the serial console on ttyS0 below.
+    # turn on the serial console on tty1 below.
+    # Note that I could not find any documentation indicating tty1 was
+    # the correct choice. I picked tty1 because that is what one
+    # particular host was using.
     ../profiles/headless.nix
 
     # The Openstack Metadata service exposes data on an EC2 API also.
@@ -36,13 +39,13 @@ in
     };
 
     boot.growPartition = true;
-    boot.kernelParams = [ "console=ttyS0" ];
+    boot.kernelParams = [ "console=tty1" ];
     boot.loader.grub.device = if (!cfg.efi) then "/dev/vda" else "nodev";
     boot.loader.grub.efiSupport = cfg.efi;
     boot.loader.grub.efiInstallAsRemovable = cfg.efi;
     boot.loader.timeout = 1;
     boot.loader.grub.extraConfig = ''
-      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
+      serial --unit=1 --speed=115200 --word=8 --parity=no --stop=1
       terminal_output console serial
       terminal_input console serial
     '';
@@ -59,8 +62,8 @@ in
 
     users.users.root.initialPassword = "foobar";
 
-    # Enable the serial console on ttyS0
-    systemd.services."serial-getty@ttyS0".enable = true;
+    # Enable the serial console on tty1
+    systemd.services."serial-getty@tty1".enable = true;
 
     # Force getting the hostname from Openstack metadata.
     networking.hostName = mkDefault "";
