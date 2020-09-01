From: "Mira Ressel" <aranea@aixah.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/qemu-vm: Don't require CONFIG_EXPERIMENTAL
Date: Tue, 01 Sep 2020 15:32:13 +0000
Message-ID: <96912.patch.8ee970442b27@nixpkgs.nixlore.dev>
In-Reply-To: <96912@nixpkgs.nixlore.dev>
References: <96912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96912/commits/8ee970442b27d7163ca218d58c763309fccded3c
X-GitHub-Login: atlaua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel stopped using this config option with version 3.9 (back in
2013!).
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 068d448c9335..7534fd744fd8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -746,7 +746,6 @@ in
         (isEnabled "EXT4_FS")
         (isYes "BLK_DEV")
         (isYes "PCI")
-        (isYes "EXPERIMENTAL")
         (isYes "NETDEVICES")
         (isYes "NET_CORE")
         (isYes "INET")
