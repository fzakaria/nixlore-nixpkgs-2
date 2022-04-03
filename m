From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Sun, 03 Apr 2022 18:46:36 +0000
Message-ID: <167064.patch.cfbb2fd8bc63@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064/commits/cfbb2fd8bc6357f7c1a1c4085a5261b81fb583a6
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index dacbb64a2dac..02492ea695f2 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -826,7 +826,7 @@ in
       };
     };
 
-    virtualisation.qemu.networkingOptions =
+    virtualisation.qemu.networkingOptions = mkDefault (
       let
         forwardingOptions = flip concatMapStrings cfg.forwardPorts
           ({ proto, from, host, guest }:
@@ -840,7 +840,7 @@ in
       [
         "-net nic,netdev=user.0,model=virtio"
         "-netdev user,id=user.0,${forwardingOptions}\"$QEMU_NET_OPTS\""
-      ];
+      ]);
 
     # FIXME: Consolidate this one day.
     virtualisation.qemu.options = mkMerge [
