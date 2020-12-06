From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Revert "Change aarch64 image to use kernel 4.19"
Date: Sun, 06 Dec 2020 01:04:43 +0000
Message-ID: <106031.patch.6c2cdac8e478@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/6c2cdac8e4781fcac2cfd37991ae3e7f3611d8f3
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bb0407ec466ee130bb9f6bdb497b908c5af38d00.
---
 nixos/modules/installer/cd-dvd/sd-image-aarch64.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
index c827be4ba215..80d89507fa68 100644
--- a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
@@ -19,7 +19,6 @@
   # - ttyAMA0: for QEMU's -machine virt
   # Also increase the amount of CMA to ensure the virtual console on the RPi3 works.
   boot.kernelParams = ["cma=32M" "console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
-  boot.kernelPackages = pkgs.linuxPackages_4_19;
 
   boot.initrd.availableKernelModules = [
     # Allows early (earlier) modesetting for the Raspberry Pi
