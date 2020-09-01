From: "Mira Ressel" <aranea@aixah.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/qemu-vm: Fix condition in requiredKernelConfig
Date: Tue, 01 Sep 2020 15:32:12 +0000
Message-ID: <96912.patch.ef5268bcab5d@nixpkgs.nixlore.dev>
In-Reply-To: <96912@nixpkgs.nixlore.dev>
References: <96912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96912/commits/ef5268bcab5d5272a8622bf429ece73dd3fe05c1
X-GitHub-Login: atlaua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'optional' just takes a single item rather than a list
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 191d7c758c0d..068d448c9335 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -751,7 +751,7 @@ in
         (isYes "NET_CORE")
         (isYes "INET")
         (isYes "NETWORK_FILESYSTEMS")
-      ] ++ optional (!cfg.graphics) [
+      ] ++ optionals (!cfg.graphics) [
         (isYes "SERIAL_8250_CONSOLE")
         (isYes "SERIAL_8250")
       ];
