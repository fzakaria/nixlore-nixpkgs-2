From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Thu, 26 Aug 2021 18:46:07 +0000
Message-ID: <135828.c906654985@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-906654985
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue occurs on an image built with the raspi kernel:
```diff
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index 165e2aa..b9d66a6 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -17,6 +17,7 @@
   # - ttyS0: for Tegra (Jetson TX1)
   # - ttyAMA0: for QEMU's -machine virt
   boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
+  boot.kernelPackages = pkgs.linuxPackages_rpi4;
 
   sdImage = {
     populateFirmwareCommands = let
diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 797fcdd..a6feaf0 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -65,12 +65,9 @@ in
       # Allwinner support
 
       # Required for early KMS
-      "sun4i-drm"
-      "sun8i-mixer" # Audio, but required for kms
-
+      
       # PWM for the backlight
-      "pwm-sun4i"
-
+      
       # Broadcom
 
       "vc4"
@@ -85,11 +82,6 @@ in
 
       # Rockchip
       "dw-hdmi"
-      "dw-mipi-dsi"
-      "rockchipdrm"
-      "rockchip-rga"
-      "phy-rockchip-pcie"
-      "pcie-rockchip-host"
 
       # Misc. uncategorized hardware

```
Built with
```
nix-build ./nixos -I nixos-config=./nixos/modules/installer/sd-card/sd-image-aarch64.nix -A config.system.build.sdImage
```

I've also tested with another SD card. It made no difference.
