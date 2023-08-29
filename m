From: "ktrinh" <ktrinh@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: Moved initrd module config to kernel.nix
Date: Tue, 29 Aug 2023 21:25:19 +0000
Message-ID: <252216.patch.f57a63e5b078@nixpkgs.nixlore.dev>
In-Reply-To: <252216@nixpkgs.nixlore.dev>
References: <252216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252216/commits/f57a63e5b078a27c9430eefb25b809c2c4595f54
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all-hardware.nix and kernel.nix has duplicate config on some modules to include in the initrd. kernel.nix supports includeDefaultModules to not include the modules but since all-hardware.nix doesn't. This essentially make includeDefaultModules useless since all-hardware.nix would have included them anway
---
 nixos/modules/profiles/all-hardware.nix | 109 ---------------
 nixos/modules/system/boot/kernel.nix    | 176 +++++++++++++++++++-----
 2 files changed, 145 insertions(+), 140 deletions(-)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 4857ea4dbeae8..3437ba2a3e6ec 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -8,115 +8,6 @@ let
   platform = pkgs.stdenv.hostPlatform;
 in
 {
-
-  # The initrd has to contain any module that might be necessary for
-  # supporting the most important parts of HW like drives.
-  boot.initrd.availableKernelModules =
-    [ # SATA/PATA support.
-      "ahci"
-
-      "ata_piix"
-
-      "sata_inic162x" "sata_nv" "sata_promise" "sata_qstor"
-      "sata_sil" "sata_sil24" "sata_sis" "sata_svw" "sata_sx4"
-      "sata_uli" "sata_via" "sata_vsc"
-
-      "pata_ali" "pata_amd" "pata_artop" "pata_atiixp" "pata_efar"
-      "pata_hpt366" "pata_hpt37x" "pata_hpt3x2n" "pata_hpt3x3"
-      "pata_it8213" "pata_it821x" "pata_jmicron" "pata_marvell"
-      "pata_mpiix" "pata_netcell" "pata_ns87410" "pata_oldpiix"
-      "pata_pcmcia" "pata_pdc2027x" "pata_qdi" "pata_rz1000"
-      "pata_serverworks" "pata_sil680" "pata_sis"
-      "pata_sl82c105" "pata_triflex" "pata_via"
-      "pata_winbond"
-
-      # SCSI support (incomplete).
-      "3w-9xxx" "3w-xxxx" "aic79xx" "aic7xxx" "arcmsr" "hpsa"
-
-      # USB support, especially for booting from USB CD-ROM
-      # drives.
-      "uas"
-
-      # SD cards.
-      "sdhci_pci"
-
-      # NVMe drives
-      "nvme"
-
-      # Firewire support.  Not tested.
-      "ohci1394" "sbp2"
-
-      # Virtio (QEMU, KVM etc.) support.
-      "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console"
-
-      # VMware support.
-      "mptspi" "vmxnet3" "vsock"
-    ] ++ lib.optional platform.isx86 "vmw_balloon"
-    ++ lib.optionals (pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) [
-      "vmw_vmci" "vmwgfx" "vmw_vsock_vmci_transport"
-
-      # Hyper-V support.
-      "hv_storvsc"
-    ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
-      # Most of the following falls into two categories:
-      #  - early KMS / early display
-      #  - early storage (e.g. USB) support
-
-      # Allows using framebuffer configured by the initial boot firmware
-      "simplefb"
-
-      # Allwinner support
-
-      # Required for early KMS
-      "sun4i-drm"
-      "sun8i-mixer" # Audio, but required for kms
-
-      # PWM for the backlight
-      "pwm-sun4i"
-
-      # Broadcom
-
-      "vc4"
-    ] ++ lib.optionals pkgs.stdenv.isAarch64 [
-      # Most of the following falls into two categories:
-      #  - early KMS / early display
-      #  - early storage (e.g. USB) support
-
-      # Broadcom
-
-      "pcie-brcmstb"
-
-      # Rockchip
-      "dw-hdmi"
-      "dw-mipi-dsi"
-      "rockchipdrm"
-      "rockchip-rga"
-      "phy-rockchip-pcie"
-      "pcie-rockchip-host"
-
-      # Misc. uncategorized hardware
-
-      # Used for some platform's integrated displays
-      "panel-simple"
-      "pwm-bl"
-
-      # Power supply drivers, some platforms need them for USB
-      "axp20x-ac-power"
-      "axp20x-battery"
-      "pinctrl-axp209"
-      "mp8859"
-
-      # USB drivers
-      "xhci-pci-renesas"
-
-      # Reset controllers
-      "reset-raspberrypi" # Triggers USB chip firmware load.
-
-      # Misc "weak" dependencies
-      "analogix-dp"
-      "analogix-anx6345" # For DP or eDP (e.g. integrated display)
-    ];
-
   # Include lots of firmware.
   hardware.enableRedistributableFirmware = true;
 
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9ea6119196761..6952c5af5a1dc 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -252,7 +252,8 @@ in
   ###### implementation
 
   config = mkMerge
-    [ (mkIf config.boot.initrd.enable {
+    [
+      (mkIf config.boot.initrd.enable {
         boot.initrd.availableKernelModules =
           optionals config.boot.initrd.includeDefaultModules ([
             # Note: most of these (especially the SATA/PATA modules)
@@ -260,41 +261,154 @@ in
             # detects them, but I'm keeping them for now for backwards
             # compatibility.
 
-            # Some SATA/PATA stuff.
+            # SATA/PATA support.
             "ahci"
+
+            "ata_piix"
+
+            "sata_inic162x"
             "sata_nv"
-            "sata_via"
+            "sata_promise"
+            "sata_qstor"
+            "sata_sil"
+            "sata_sil24"
             "sata_sis"
+            "sata_svw"
+            "sata_sx4"
             "sata_uli"
-            "ata_piix"
+            "sata_via"
+            "sata_vsc"
+
+            "pata_ali"
+            "pata_amd"
+            "pata_artop"
+            "pata_atiixp"
+            "pata_efar"
+            "pata_hpt366"
+            "pata_hpt37x"
+            "pata_hpt3x2n"
+            "pata_hpt3x3"
+            "pata_it8213"
+            "pata_it821x"
+            "pata_jmicron"
             "pata_marvell"
-
-            # Standard SCSI stuff.
-            "sd_mod"
-            "sr_mod"
-
-            # SD cards and internal eMMC drives.
-            "mmc_block"
-
-            # Support USB keyboards, in case the boot fails and we only have
-            # a USB keyboard, or for LUKS passphrase prompt.
-            "uhci_hcd"
-            "ehci_hcd"
-            "ehci_pci"
-            "ohci_hcd"
-            "ohci_pci"
-            "xhci_hcd"
-            "xhci_pci"
-            "usbhid"
-            "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat"
-            "hid_logitech_hidpp" "hid_logitech_dj" "hid_microsoft" "hid_cherry"
-
-          ] ++ optionals pkgs.stdenv.hostPlatform.isx86 [
-            # Misc. x86 keyboard stuff.
-            "pcips2" "atkbd" "i8042"
-
-            # x86 RTC needed by the stage 2 init script.
-            "rtc_cmos"
+            "pata_mpiix"
+            "pata_netcell"
+            "pata_ns87410"
+            "pata_oldpiix"
+            "pata_pcmcia"
+            "pata_pdc2027x"
+            "pata_qdi"
+            "pata_rz1000"
+            "pata_serverworks"
+            "pata_sil680"
+            "pata_sis"
+            "pata_sl82c105"
+            "pata_triflex"
+            "pata_via"
+            "pata_winbond"
+
+            # SCSI support (incomplete).
+            "3w-9xxx"
+            "3w-xxxx"
+            "aic79xx"
+            "aic7xxx"
+            "arcmsr"
+            "hpsa"
+
+            # USB support, especially for booting from USB CD-ROM
+            # drives.
+            "uas"
+
+            # SD cards.
+            "sdhci_pci"
+
+            # NVMe drives
+            "nvme"
+
+            # Firewire support.  Not tested.
+            "ohci1394"
+            "sbp2"
+
+            # Virtio (QEMU, KVM etc.) support.
+            "virtio_net"
+            "virtio_pci"
+            "virtio_mmio"
+            "virtio_blk"
+            "virtio_scsi"
+            "virtio_balloon"
+            "virtio_console"
+
+            # VMware support.
+            "mptspi"
+            "vmxnet3"
+            "vsock"
+          ] ++ lib.optional pkgs.stdenv.hostPlatform.isx86 "vmw_balloon"
+          ++ lib.optionals (pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) [
+            "vmw_vmci"
+            "vmwgfx"
+            "vmw_vsock_vmci_transport"
+
+            # Hyper-V support.
+            "hv_storvsc"
+          ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
+            # Most of the following falls into two categories:
+            #  - early KMS / early display
+            #  - early storage (e.g. USB) support
+
+            # Allows using framebuffer configured by the initial boot firmware
+            "simplefb"
+
+            # Allwinner support
+
+            # Required for early KMS
+            "sun4i-drm"
+            "sun8i-mixer" # Audio, but required for kms
+
+            # PWM for the backlight
+            "pwm-sun4i"
+
+            # Broadcom
+
+            "vc4"
+          ] ++ lib.optionals pkgs.stdenv.isAarch64 [
+            # Most of the following falls into two categories:
+            #  - early KMS / early display
+            #  - early storage (e.g. USB) support
+
+            # Broadcom
+
+            "pcie-brcmstb"
+
+            # Rockchip
+            "dw-hdmi"
+            "dw-mipi-dsi"
+            "rockchipdrm"
+            "rockchip-rga"
+            "phy-rockchip-pcie"
+            "pcie-rockchip-host"
+
+            # Misc. uncategorized hardware
+
+            # Used for some platform's integrated displays
+            "panel-simple"
+            "pwm-bl"
+
+            # Power supply drivers, some platforms need them for USB
+            "axp20x-ac-power"
+            "axp20x-battery"
+            "pinctrl-axp209"
+            "mp8859"
+
+            # USB drivers
+            "xhci-pci-renesas"
+
+            # Reset controllers
+            "reset-raspberrypi" # Triggers USB chip firmware load.
+
+            # Misc "weak" dependencies
+            "analogix-dp"
+            "analogix-anx6345" # For DP or eDP (e.g. integrated display)
           ]);
 
         boot.initrd.kernelModules =
