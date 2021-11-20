From: "Andrew Abbott" <andrew@mirx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert "sd-image-aarch64: Add console command line for Rock[Pro]64"
Date: Sat, 20 Nov 2021 02:44:34 +0000
Message-ID: <146725.patch.9fe548d20865@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725/commits/9fe548d20865772cddf25d07ab2d98733d204d78
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to complications with how consoles currently work in NixOS, this may
not work as expected in all cases. For now, we'll leave this change out.

This means that the generic AArch64 image needs to be modified to get
console output on RockPro64 and Rock64:

Mount the root partition (the larger one) on a PC, edit
boot/extlinux/extlinux.conf and replace
  console=ttyS0,115200n8
with
  console=ttyS2,1500000n8

It is probably also needed in the NixOS system configuration under
`boot.kernelParams`.

See discussion at https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753626276
---
 nixos/modules/installer/sd-card/sd-image-aarch64.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index beaa639f6ff2..165e2aac27b4 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -14,10 +14,9 @@
   boot.consoleLogLevel = lib.mkDefault 7;
 
   # The serial ports listed here are:
-  # - ttyS2: for RockPro64 and Rock64 (1500000 baud to match the bootloader)
   # - ttyS0: for Tegra (Jetson TX1)
   # - ttyAMA0: for QEMU's -machine virt
-  boot.kernelParams = [ "console=ttyS2,1500000n8" "console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0" ];
+  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
 
   sdImage = {
     populateFirmwareCommands = let
