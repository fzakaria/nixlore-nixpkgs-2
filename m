From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: add -device virtio-keyboard to opts
Date: Sun, 19 Dec 2021 15:28:08 +0000
Message-ID: <151326.patch.eef8ee13b559@nixpkgs.nixlore.dev>
In-Reply-To: <151326@nixpkgs.nixlore.dev>
References: <151326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151326/commits/eef8ee13b5595e04be7c524d87c681d974b95841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by default a ps/2 keyboard input is used which seems to cause issues
on aarch64-linux when the machine is used high load, causing the keymap
qwertz test to always fail and azerty to sometimes fail
See https://github.com/NixOS/nixpkgs/issues/147294

(cherry picked from commit 39c5525cb157b09dc5eae482bcff82a1c477ad2f)
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index d9935bcafb71..589f28768c6a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -620,6 +620,7 @@ in
 
     # FIXME: Consolidate this one day.
     virtualisation.qemu.options = mkMerge [
+      [ "-device virtio-keyboard" ]
       (mkIf (pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) [
         "-usb" "-device usb-tablet,bus=usb-bus.0"
       ])
