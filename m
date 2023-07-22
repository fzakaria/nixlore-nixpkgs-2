From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/virtualisation/qemu-vm: disable bootloader when not needed
Date: Sat, 22 Jul 2023 20:41:28 +0000
Message-ID: <244907.patch.9a868b6405c3@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/9a868b6405c3103cf1a709632e5c7d566a0f1163
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index db3dcc17b88f..d7e80a1cb077 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1047,6 +1047,9 @@ in
     # as it cannot work in the absence of a bootloader.
     boot.loader.directBoot.enable = cfg.directBoot.enable;
 
+    # A bootloader is not required if we are direct booting.
+    boot.enable = !cfg.directBoot.enable;
+
     boot.initrd.kernelModules = optionals (cfg.useNixStoreImage && !cfg.writableStore) [ "erofs" ];
 
     boot.initrd.postMountCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
