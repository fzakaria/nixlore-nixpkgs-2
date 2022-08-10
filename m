From: "Antoine Mazeas" <antoine@karthanis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uboot: Copy additional DT property for pi400 PHY
Date: Wed, 10 Aug 2022 13:03:37 +0000
Message-ID: <185905.patch.b31adebcfca8@nixpkgs.nixlore.dev>
In-Reply-To: <185905@nixpkgs.nixlore.dev>
References: <185905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185905/commits/b31adebcfca8e1823c15b995feb17e583239f46c
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

THe kernel would not be able to enable the ethernet PHY device because of a discrepancy between the actual PHY address as provided by the firmware and the address specified in the kernel DTB for the Pi 400.

This additional patch builds on the previous one, carrying over the relevant property.

Signed-off-by: Antoine Mazeas <antoine@karthanis.net>
---
 ...-PHY-address-from-fw-DT-to-loaded-DT.patch | 29 +++++++++++++++++++
 pkgs/misc/uboot/default.nix                   |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/misc/uboot/0002-rpi-Copy-eth-PHY-address-from-fw-DT-to-loaded-DT.patch

diff --git a/pkgs/misc/uboot/0002-rpi-Copy-eth-PHY-address-from-fw-DT-to-loaded-DT.patch b/pkgs/misc/uboot/0002-rpi-Copy-eth-PHY-address-from-fw-DT-to-loaded-DT.patch
new file mode 100644
index 000000000000..cd047e2d6363
--- /dev/null
+++ b/pkgs/misc/uboot/0002-rpi-Copy-eth-PHY-address-from-fw-DT-to-loaded-DT.patch
@@ -0,0 +1,29 @@
+From 15f872f2db217d87dff2ae304b96096068b0de32 Mon Sep 17 00:00:00 2001
+From: Antoine Mazeas <antoine@karthanis.net>
+Date: Wed, 10 Aug 2022 13:51:21 +0200
+Subject: [PATCH 2/2] rpi: Copy eth PHY address from fw DT to loaded DT
+
+Some Raspberry Pi 400 boards, specifically rev 1.1, have a different address for the ethernet PHY device than what is provided by the kernel DTB. The correct address is provided by the firmware, so we should carry it over into the loaded device tree so that ethernet works on such boards.
+
+Signed-off-by: Antoine Mazeas <antoine@karthanis.net>
+---
+ board/raspberrypi/rpi/rpi.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/board/raspberrypi/rpi/rpi.c b/board/raspberrypi/rpi/rpi.c
+index 28b6f52506..793fd1aa30 100644
+--- a/board/raspberrypi/rpi/rpi.c
++++ b/board/raspberrypi/rpi/rpi.c
+@@ -548,6 +548,9 @@ void  update_fdt_from_fw(void *fdt, void *fw_fdt)
+ 
+ 	/* kernel address randomisation seed as provided by the firmware */
+ 	copy_property(fdt, fw_fdt, "/chosen", "kaslr-seed");
++
++	/* address of the PHY device as provided by the firmware  */
++	copy_property(fdt, fw_fdt, "ethernet0/mdio@e14/ethernet-phy@1", "reg");
+ }
+ 
+ int ft_board_setup(void *blob, struct bd_info *bd)
+-- 
+2.37.1
+
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index acb9675213d2..85be107981db 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -49,6 +49,10 @@ let
       # See also: https://github.com/NixOS/nixpkgs/issues/135828
       # Source: https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1-sjoerd@collabora.com/
       ./0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
+
+      # also copy the correct ethernet PHY address to ensure ethernet works
+      # See: https://github.com/NixOS/nixpkgs/issues/183019
+      ./0002-rpi-Copy-eth-PHY-address-from-fw-DT-to-loaded-DT.patch
     ] ++ extraPatches;
 
     postPatch = ''
