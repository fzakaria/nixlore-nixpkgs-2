From: "Mira Ressel" <aranea@aixah.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/qemu-vm: Update system.requiredKernelConfig
Date: Tue, 01 Sep 2020 15:32:14 +0000
Message-ID: <96912.patch.a7de454a762c@nixpkgs.nixlore.dev>
In-Reply-To: <96912@nixpkgs.nixlore.dev>
References: <96912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96912/commits/a7de454a762cd6bda49a33c8531a553d67bce231
X-GitHub-Login: atlaua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verify that all kernel modules which are required for mounting
/nix/store in the VM are present.
---
 nixos/modules/virtualisation/qemu-vm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 7534fd744fd8..33da920e94cc 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -744,6 +744,8 @@ in
         (isEnabled "VIRTIO_PCI")
         (isEnabled "VIRTIO_NET")
         (isEnabled "EXT4_FS")
+        (isEnabled "NET_9P_VIRTIO")
+        (isEnabled "9P_FS")
         (isYes "BLK_DEV")
         (isYes "PCI")
         (isYes "NETDEVICES")
@@ -753,6 +755,8 @@ in
       ] ++ optionals (!cfg.graphics) [
         (isYes "SERIAL_8250_CONSOLE")
         (isYes "SERIAL_8250")
+      ] ++ optionals (cfg.writableStore) [
+        (isEnabled "OVERLAY_FS")
       ];
 
   };
