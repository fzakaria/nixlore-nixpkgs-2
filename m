From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] ubootRaspberryPi4_64bit: rebase patch series
Date: Tue, 26 Apr 2022 22:30:54 +0000
Message-ID: <170528.patch.77bb75d6a24e@nixpkgs.nixlore.dev>
In-Reply-To: <170528@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528/commits/77bb75d6a24e28d2b1f3be54c4194b22b63d054f
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix                   |  18 +-
 ...cm283x-don-t-explicitly-disable-init.patch |  54 ----
 .../0001-rpi-add-NVMe-to-boot-order.patch     |  41 +++
 ...ect-the-prps-per-page-calculation-me.patch |  41 +++
 ...cm283x-allow-to-spawn-any-PL011-UART.patch |  68 -----
 ...usb-xhci-reset-endpoint-on-USB-stall.patch |  87 ------
 ...prove-readability-of-nvme_setup_prps.patch |  51 ----
 .../0003-rpi-add-NVMe-to-boot-order.patch     |  44 ---
 ...ke-driver-compatible-with-downstream.patch |  30 ++
 ...ect-the-prps-per-page-calculation-me.patch |  44 ---
 ...cm283x-don-t-explicitly-disable-init.patch |  53 ++++
 ...se-pointer-for-CPU-addressed-buffers.patch | 263 ------------------
 ...cm283x-allow-to-spawn-any-PL011-UART.patch |  65 +++++
 ...irtual-addresses-into-the-bus-s-addr.patch | 198 -------------
 ...ke-driver-compatible-with-downstream.patch |  33 ---
 ...prove-readability-of-nvme_setup_prps.patch |  48 ++++
 ...se-pointer-for-CPU-addressed-buffers.patch | 260 +++++++++++++++++
 ...irtual-addresses-into-the-bus-s-addr.patch | 195 +++++++++++++
 18 files changed, 741 insertions(+), 852 deletions(-)
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0001-drivers-bcm283x-don-t-explicitly-disable-init.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0002-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0002-usb-xhci-reset-endpoint-on-USB-stall.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0003-nvme-improve-readability-of-nvme_setup_prps.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0003-rpi-add-NVMe-to-boot-order.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0004-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0004-nvme-Use-pointer-for-CPU-addressed-buffers.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0005-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
 delete mode 100644 pkgs/misc/uboot/rpi-cm4/0005-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
 create mode 100644 pkgs/misc/uboot/rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index abcf0e027617..23a79329b911 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -425,16 +425,14 @@ in {
       CONFIG_USB_XHCI_BRCM=y
     '';
     extraPatches = [
-      ./rpi-cm4/0002-usb-xhci-reset-endpoint-on-USB-stall.patch
-      ./rpi-cm4/0003-rpi-add-NVMe-to-boot-order.patch
-      ./rpi-cm4/0004-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
-      ./rpi-cm4/0005-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
-
-      ./rpi-cm4/0001-drivers-bcm283x-don-t-explicitly-disable-init.patch
-      ./rpi-cm4/0002-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
-      ./rpi-cm4/0003-nvme-improve-readability-of-nvme_setup_prps.patch
-      ./rpi-cm4/0004-nvme-Use-pointer-for-CPU-addressed-buffers.patch
-      ./rpi-cm4/0005-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
+      ./rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch
+      ./rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
+      ./rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
+      ./rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
+      ./rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
+      ./rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
+      ./rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
+      ./rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
     ];
   };
 
diff --git a/pkgs/misc/uboot/rpi-cm4/0001-drivers-bcm283x-don-t-explicitly-disable-init.patch b/pkgs/misc/uboot/rpi-cm4/0001-drivers-bcm283x-don-t-explicitly-disable-init.patch
deleted file mode 100644
index 59e7234dde9f..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0001-drivers-bcm283x-don-t-explicitly-disable-init.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 78704bc154d695ee16fdf8396f4d60b740190014 Mon Sep 17 00:00:00 2001
-Message-Id: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 14 Apr 2022 12:15:26 +0200
-Subject: [PATCH 1/5] drivers: bcm283x: don't explicitly disable init
-
-It seems that the reason why init doesn't succeed is the lack of clock
-support in U-Boot. Setting the default clock of 48MHz for the PL011
-UARTs makes reinitialization work consistently.
-
-Note that for the first UART the "skip-init" is anyways set in the
-device tree. This will only affect probing of UARTs not enabled by
-firmware.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/serial/serial_bcm283x_pl011.c | 6 ------
- include/configs/rpi.h                 | 3 +++
- 2 files changed, 3 insertions(+), 6 deletions(-)
-
-diff --git a/drivers/serial/serial_bcm283x_pl011.c b/drivers/serial/serial_bcm283x_pl011.c
-index 2d2e970316..182274036c 100644
---- a/drivers/serial/serial_bcm283x_pl011.c
-+++ b/drivers/serial/serial_bcm283x_pl011.c
-@@ -51,12 +51,6 @@ static int bcm283x_pl011_serial_probe(struct udevice *dev)
- 	if (ret)
- 		return ret;
- 
--	/*
--	 * TODO: Reinitialization doesn't always work for now, just skip
--	 *       init always - we know we're already initialized
--	 */
--	plat->skip_init = true;
--
- 	return pl01x_serial_probe(dev);
- }
- 
-diff --git a/include/configs/rpi.h b/include/configs/rpi.h
-index e24c94c7d2..98ba4dc052 100644
---- a/include/configs/rpi.h
-+++ b/include/configs/rpi.h
-@@ -40,6 +40,9 @@
- #define CONFIG_SYS_BOOTM_LEN		SZ_64M
- #endif
- 
-+/* Define PL011 default clock */
-+#define CONFIG_PL011_CLOCK		48000000
-+
- /* Devices */
- /* GPIO */
- #define CONFIG_BCM2835_GPIO
--- 
-2.36.0
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch b/pkgs/misc/uboot/rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch
new file mode 100644
index 000000000000..34a0add42afc
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch
@@ -0,0 +1,41 @@
+From d39555653d3d67cc2e5873180a48fc1582cbb534 Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Tue, 29 Dec 2020 23:34:52 +0100
+Subject: [PATCH 1/8] rpi: add NVMe to boot order
+
+The Compute Module 4 I/O Board can support a NVMe. Add NVMe to the boot
+order.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ include/configs/rpi.h | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/include/configs/rpi.h b/include/configs/rpi.h
+index 4c5c1ac31f..e24c94c7d2 100644
+--- a/include/configs/rpi.h
++++ b/include/configs/rpi.h
+@@ -143,6 +143,12 @@
+ 	#define BOOT_TARGET_MMC(func)
+ #endif
+ 
++#if CONFIG_IS_ENABLED(CMD_NVME)
++	#define BOOT_TARGET_NVME(func) func(NVME, nvme, 0)
++#else
++	#define BOOT_TARGET_NVME(func)
++#endif
++
+ #if CONFIG_IS_ENABLED(CMD_USB)
+ 	#define BOOT_TARGET_USB(func) func(USB, usb, 0)
+ #else
+@@ -163,6 +169,7 @@
+ 
+ #define BOOT_TARGET_DEVICES(func) \
+ 	BOOT_TARGET_MMC(func) \
++	BOOT_TARGET_NVME(func) \
+ 	BOOT_TARGET_USB(func) \
+ 	BOOT_TARGET_PXE(func) \
+ 	BOOT_TARGET_DHCP(func)
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch b/pkgs/misc/uboot/rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
new file mode 100644
index 000000000000..26899a46df18
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
@@ -0,0 +1,41 @@
+From 88e6bbedcc9c95db7de9a537a617520c60e4e86d Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 23 Sep 2021 23:43:31 +0200
+Subject: [PATCH 2/8] Revert "nvme: Correct the prps per page calculation
+ method"
+
+This reverts commit 859b33c948945f7904f60a2c12a3792d356d51ad.
+
+If there is more than one PRP List the last entry is a pointer to
+the next list. From the NVM Express specification:
+
+"The last entry within a memory page, as indicated by the memory page
+size in the CC.MPS field, shall be a PRP List pointer if there is more
+than a single memory page of data to be transferred."
+
+For the purpose of calculating the number of pages required for PRP
+lists we should always assume that the last entry is required for
+the next PRP list.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+Cc: Wesley Sheng <wesleyshenggit@sina.com>
+---
+ drivers/nvme/nvme.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
+index 3c529a2fce..3bda491e12 100644
+--- a/drivers/nvme/nvme.c
++++ b/drivers/nvme/nvme.c
+@@ -81,7 +81,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 	u64 *prp_pool;
+ 	int length = total_len;
+ 	int i, nprps;
+-	u32 prps_per_page = page_size >> 3;
++	u32 prps_per_page = (page_size >> 3) - 1;
+ 	u32 num_pages;
+ 
+ 	length -= (page_size - offset);
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0002-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch b/pkgs/misc/uboot/rpi-cm4/0002-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
deleted file mode 100644
index 7ce52e15c573..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0002-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From c2447aa922068cebd9bbaac45acae3d853abf687 Mon Sep 17 00:00:00 2001
-Message-Id: <c2447aa922068cebd9bbaac45acae3d853abf687.1650924333.git.stefan@agner.ch>
-In-Reply-To: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-References: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 14 Apr 2022 12:18:41 +0200
-Subject: [PATCH 2/5] drivers: bcm283x: allow to spawn any PL011 UART
-
-The current code checks pinmux for the first PL011 only. Raspberry Pi 4
-has multiple PL011 UARTs. This code prevents probing of other UARTs in
-case the first PL011 UART is not active.
-
-Furthermore, U-Boot supports pinmuxing, hence the pins should be muxed
-at this point anyway. Drop the check entirly.
-
-This allows to use other UARTs as stdout paths (e.g. stdout-path =
-"serial5:115200n8").
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/serial/serial_bcm283x_pl011.c | 27 ---------------------------
- 1 file changed, 27 deletions(-)
-
-diff --git a/drivers/serial/serial_bcm283x_pl011.c b/drivers/serial/serial_bcm283x_pl011.c
-index 182274036c..98628e1ca4 100644
---- a/drivers/serial/serial_bcm283x_pl011.c
-+++ b/drivers/serial/serial_bcm283x_pl011.c
-@@ -11,37 +11,10 @@
- #include <serial.h>
- #include "serial_pl01x_internal.h"
- 
--/*
-- * Check if this serial device is muxed
-- *
-- * The serial device will only work properly if it has been muxed to the serial
-- * pins by firmware. Check whether that happened here.
-- *
-- * @return true if serial device is muxed, false if not
-- */
--static bool bcm283x_is_serial_muxed(void)
--{
--	int serial_gpio = 15;
--	struct udevice *dev;
--
--	if (uclass_first_device(UCLASS_PINCTRL, &dev) || !dev)
--		return false;
--
--	if (pinctrl_get_gpio_mux(dev, 0, serial_gpio) != BCM2835_GPIO_ALT0)
--		return false;
--
--	return true;
--}
--
- static int bcm283x_pl011_serial_probe(struct udevice *dev)
- {
--	struct pl01x_serial_plat *plat = dev_get_plat(dev);
- 	int ret;
- 
--	/* Don't spawn the device if it's not muxed */
--	if (!bcm283x_is_serial_muxed())
--		return -ENODEV;
--
- 	/*
- 	 * Read the ofdata here rather than in an of_to_plat() method
- 	 * since we need the soc simple-bus to be probed so that the 'ranges'
--- 
-2.36.0
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0002-usb-xhci-reset-endpoint-on-USB-stall.patch b/pkgs/misc/uboot/rpi-cm4/0002-usb-xhci-reset-endpoint-on-USB-stall.patch
deleted file mode 100644
index 52124de7da14..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0002-usb-xhci-reset-endpoint-on-USB-stall.patch
+++ /dev/null
@@ -1,87 +0,0 @@
-From c942eb452c1c31fe6259178b6e9fea5456d7fb9c Mon Sep 17 00:00:00 2001
-Message-Id: <c942eb452c1c31fe6259178b6e9fea5456d7fb9c.1645627172.git.stefan@agner.ch>
-In-Reply-To: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-References: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Mon, 27 Sep 2021 12:28:04 +0200
-Subject: [PATCH 2/5] usb: xhci: reset endpoint on USB stall
-
-There are devices which cause a USB stall when trying to read strings.
-Specifically Arduino Mega R3 stalls when trying to read the product
-string.
-
-The stall currently remains unhandled, and subsequent retries submit new
-transfers on a stopped endpoint which ultimately cause a crash in
-abort_td():
-WARN halted endpoint, queueing URB anyway.
-XHCI control transfer timed out, aborting...
-Unexpected XHCI event TRB, skipping... (3affe040 00000000 13000000 02008401)
-BUG at drivers/usb/host/xhci-ring.c:505/abort_td()!
-BUG!
-resetting ...
-
-Linux seems to be able to recover from the stall by issuing a
-TRB_RESET_EP command.
-
-Introduce reset_ep() which issues a TRB_RESET_EP followed by setting the
-transfer ring dequeue pointer via TRB_SET_DEQ. This allows to properly
-recover from a USB stall error and continue communicating with the USB
-device.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/usb/host/xhci-ring.c | 31 +++++++++++++++++++++++++++++++
- 1 file changed, 31 insertions(+)
-
-diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
-index 35bd5cd29e..430823cb9d 100644
---- a/drivers/usb/host/xhci-ring.c
-+++ b/drivers/usb/host/xhci-ring.c
-@@ -481,6 +481,33 @@ union xhci_trb *xhci_wait_for_event(struct xhci_ctrl *ctrl, trb_type expected)
- 	BUG();
- }
- 
-+/*
-+ * Issue reset endpoint command for an endpoint. This is required to recover
-+ * a halted endpoint (e.g. due to a stall error).
-+ */
-+static void reset_ep(struct usb_device *udev, int ep_index)
-+{
-+	struct xhci_ctrl *ctrl = xhci_get_ctrl(udev);
-+	struct xhci_ring *ring =  ctrl->devs[udev->slot_id]->eps[ep_index].ring;
-+	union xhci_trb *event;
-+	u32 field;
-+
-+	printf("Resetting EP...\n");
-+	xhci_queue_command(ctrl, NULL, udev->slot_id, ep_index, TRB_RESET_EP);
-+	event = xhci_wait_for_event(ctrl, TRB_COMPLETION);
-+	field = le32_to_cpu(event->trans_event.flags);
-+	BUG_ON(TRB_TO_SLOT_ID(field) != udev->slot_id);
-+	xhci_acknowledge_event(ctrl);
-+
-+	xhci_queue_command(ctrl, (void *)((uintptr_t)ring->enqueue |
-+		ring->cycle_state), udev->slot_id, ep_index, TRB_SET_DEQ);
-+	event = xhci_wait_for_event(ctrl, TRB_COMPLETION);
-+	BUG_ON(TRB_TO_SLOT_ID(le32_to_cpu(event->event_cmd.flags))
-+		!= udev->slot_id || GET_COMP_CODE(le32_to_cpu(
-+		event->event_cmd.status)) != COMP_SUCCESS);
-+	xhci_acknowledge_event(ctrl);
-+}
-+
- /*
-  * Stops transfer processing for an endpoint and throws away all unprocessed
-  * TRBs by setting the xHC's dequeue pointer to our enqueue pointer. The next
-@@ -928,6 +955,10 @@ int xhci_ctrl_tx(struct usb_device *udev, unsigned long pipe,
- 
- 	record_transfer_result(udev, event, length);
- 	xhci_acknowledge_event(ctrl);
-+	if (udev->status == USB_ST_STALLED) {
-+		reset_ep(udev, ep_index);
-+		return -EPIPE;
-+	}
- 
- 	/* Invalidate buffer to make it available to usb-core */
- 	if (length > 0)
--- 
-2.35.1
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0003-nvme-improve-readability-of-nvme_setup_prps.patch b/pkgs/misc/uboot/rpi-cm4/0003-nvme-improve-readability-of-nvme_setup_prps.patch
deleted file mode 100644
index 1ca9d0c1253f..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0003-nvme-improve-readability-of-nvme_setup_prps.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-From 78924e9cf8c4af0baafcb2e7224bf04ad65276de Mon Sep 17 00:00:00 2001
-Message-Id: <78924e9cf8c4af0baafcb2e7224bf04ad65276de.1650924333.git.stefan@agner.ch>
-In-Reply-To: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-References: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 23 Sep 2021 23:52:44 +0200
-Subject: [PATCH 3/5] nvme: improve readability of nvme_setup_prps()
-
-Improve readability by introducing consts, reuse consts where
-appropriate and adding variables with discriptive name.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/nvme/nvme.c | 10 +++++-----
- 1 file changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
-index 3bda491e12..1601651449 100644
---- a/drivers/nvme/nvme.c
-+++ b/drivers/nvme/nvme.c
-@@ -76,12 +76,12 @@ static int nvme_wait_ready(struct nvme_dev *dev, bool enabled)
- static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 			   int total_len, u64 dma_addr)
- {
--	u32 page_size = dev->page_size;
-+	const u32 page_size = dev->page_size;
-+	const u32 prps_per_page = (page_size >> 3) - 1;
- 	int offset = dma_addr & (page_size - 1);
- 	u64 *prp_pool;
- 	int length = total_len;
- 	int i, nprps;
--	u32 prps_per_page = (page_size >> 3) - 1;
- 	u32 num_pages;
- 
- 	length -= (page_size - offset);
-@@ -119,9 +119,9 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 	prp_pool = dev->prp_pool;
- 	i = 0;
- 	while (nprps) {
--		if (i == ((page_size >> 3) - 1)) {
--			*(prp_pool + i) = cpu_to_le64((ulong)prp_pool +
--					page_size);
-+		if (i == prps_per_page) {
-+			u64 next_prp_list = (u64)prp_pool + page_size;
-+			*(prp_pool + i) = cpu_to_le64(next_prp_list);
- 			i = 0;
- 			prp_pool += page_size;
- 		}
--- 
-2.36.0
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0003-rpi-add-NVMe-to-boot-order.patch b/pkgs/misc/uboot/rpi-cm4/0003-rpi-add-NVMe-to-boot-order.patch
deleted file mode 100644
index f5e9462e89b5..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0003-rpi-add-NVMe-to-boot-order.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From ae45864457182fcaa67911e1e3d8db242dff3646 Mon Sep 17 00:00:00 2001
-Message-Id: <ae45864457182fcaa67911e1e3d8db242dff3646.1645627172.git.stefan@agner.ch>
-In-Reply-To: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-References: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Tue, 29 Dec 2020 23:34:52 +0100
-Subject: [PATCH 3/5] rpi: add NVMe to boot order
-
-The Compute Module 4 I/O Board can support a NVMe. Add NVMe to the boot
-order.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- include/configs/rpi.h | 7 +++++++
- 1 file changed, 7 insertions(+)
-
-diff --git a/include/configs/rpi.h b/include/configs/rpi.h
-index 4c5c1ac31f..e24c94c7d2 100644
---- a/include/configs/rpi.h
-+++ b/include/configs/rpi.h
-@@ -143,6 +143,12 @@
- 	#define BOOT_TARGET_MMC(func)
- #endif
- 
-+#if CONFIG_IS_ENABLED(CMD_NVME)
-+	#define BOOT_TARGET_NVME(func) func(NVME, nvme, 0)
-+#else
-+	#define BOOT_TARGET_NVME(func)
-+#endif
-+
- #if CONFIG_IS_ENABLED(CMD_USB)
- 	#define BOOT_TARGET_USB(func) func(USB, usb, 0)
- #else
-@@ -163,6 +169,7 @@
- 
- #define BOOT_TARGET_DEVICES(func) \
- 	BOOT_TARGET_MMC(func) \
-+	BOOT_TARGET_NVME(func) \
- 	BOOT_TARGET_USB(func) \
- 	BOOT_TARGET_PXE(func) \
- 	BOOT_TARGET_DHCP(func)
--- 
-2.35.1
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch b/pkgs/misc/uboot/rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
new file mode 100644
index 000000000000..b3fb1b51be49
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
@@ -0,0 +1,30 @@
+From bcc994f717e3835c66e5ff85d78f314a427312fa Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 7 Oct 2021 12:02:39 +0200
+Subject: [PATCH 3/8] usb: xhci-brcm: Make driver compatible with downstream
+ device tree
+
+The downstream device tree uses just "generic-xhci" as compatible
+string. Use this string to make U-Boot work with the downstream Kernel.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/usb/host/xhci-brcm.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/drivers/usb/host/xhci-brcm.c b/drivers/usb/host/xhci-brcm.c
+index fe17924028..0c6938187b 100644
+--- a/drivers/usb/host/xhci-brcm.c
++++ b/drivers/usb/host/xhci-brcm.c
+@@ -82,7 +82,7 @@ static int xhci_brcm_deregister(struct udevice *dev)
+ }
+ 
+ static const struct udevice_id xhci_brcm_ids[] = {
+-	{ .compatible = "brcm,generic-xhci" },
++	{ .compatible = "generic-xhci" },
+ 	{ }
+ };
+ 
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0004-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch b/pkgs/misc/uboot/rpi-cm4/0004-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
deleted file mode 100644
index 2bd7d9e868f0..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0004-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 3a13ff4eb509e8e80a52ae45c9a5573e745803c3 Mon Sep 17 00:00:00 2001
-Message-Id: <3a13ff4eb509e8e80a52ae45c9a5573e745803c3.1645627172.git.stefan@agner.ch>
-In-Reply-To: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-References: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 23 Sep 2021 23:43:31 +0200
-Subject: [PATCH 4/5] Revert "nvme: Correct the prps per page calculation
- method"
-
-This reverts commit 859b33c948945f7904f60a2c12a3792d356d51ad.
-
-If there is more than one PRP List the last entry is a pointer to
-the next list. From the NVM Express specification:
-
-"The last entry within a memory page, as indicated by the memory page
-size in the CC.MPS field, shall be a PRP List pointer if there is more
-than a single memory page of data to be transferred."
-
-For the purpose of calculating the number of pages required for PRP
-lists we should always assume that the last entry is required for
-the next PRP list.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
-Cc: Wesley Sheng <wesleyshenggit@sina.com>
----
- drivers/nvme/nvme.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
-index 3c529a2fce..3bda491e12 100644
---- a/drivers/nvme/nvme.c
-+++ b/drivers/nvme/nvme.c
-@@ -81,7 +81,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 	u64 *prp_pool;
- 	int length = total_len;
- 	int i, nprps;
--	u32 prps_per_page = page_size >> 3;
-+	u32 prps_per_page = (page_size >> 3) - 1;
- 	u32 num_pages;
- 
- 	length -= (page_size - offset);
--- 
-2.35.1
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch b/pkgs/misc/uboot/rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
new file mode 100644
index 000000000000..630da9725e10
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
@@ -0,0 +1,53 @@
+From dcb1d1594345d89733559ed2ce19f5cfcf352512 Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 14 Apr 2022 12:15:26 +0200
+Subject: [PATCH 4/8] drivers: bcm283x: don't explicitly disable init
+
+It seems that the reason why init doesn't succeed is the lack of clock
+support in U-Boot. Setting the default clock of 48MHz for the PL011
+UARTs makes reinitialization work consistently.
+
+Note that for the first UART the "skip-init" is anyways set in the
+device tree. This will only affect probing of UARTs not enabled by
+firmware.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/serial/serial_bcm283x_pl011.c | 6 ------
+ include/configs/rpi.h                 | 3 +++
+ 2 files changed, 3 insertions(+), 6 deletions(-)
+
+diff --git a/drivers/serial/serial_bcm283x_pl011.c b/drivers/serial/serial_bcm283x_pl011.c
+index 2d2e970316..182274036c 100644
+--- a/drivers/serial/serial_bcm283x_pl011.c
++++ b/drivers/serial/serial_bcm283x_pl011.c
+@@ -51,12 +51,6 @@ static int bcm283x_pl011_serial_probe(struct udevice *dev)
+ 	if (ret)
+ 		return ret;
+ 
+-	/*
+-	 * TODO: Reinitialization doesn't always work for now, just skip
+-	 *       init always - we know we're already initialized
+-	 */
+-	plat->skip_init = true;
+-
+ 	return pl01x_serial_probe(dev);
+ }
+ 
+diff --git a/include/configs/rpi.h b/include/configs/rpi.h
+index e24c94c7d2..98ba4dc052 100644
+--- a/include/configs/rpi.h
++++ b/include/configs/rpi.h
+@@ -40,6 +40,9 @@
+ #define CONFIG_SYS_BOOTM_LEN		SZ_64M
+ #endif
+ 
++/* Define PL011 default clock */
++#define CONFIG_PL011_CLOCK		48000000
++
+ /* Devices */
+ /* GPIO */
+ #define CONFIG_BCM2835_GPIO
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0004-nvme-Use-pointer-for-CPU-addressed-buffers.patch b/pkgs/misc/uboot/rpi-cm4/0004-nvme-Use-pointer-for-CPU-addressed-buffers.patch
deleted file mode 100644
index 1a25f4ce1b3a..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0004-nvme-Use-pointer-for-CPU-addressed-buffers.patch
+++ /dev/null
@@ -1,263 +0,0 @@
-From e040d976ecbdd8071bbcb73d78e17ababa88c51f Mon Sep 17 00:00:00 2001
-Message-Id: <e040d976ecbdd8071bbcb73d78e17ababa88c51f.1650924333.git.stefan@agner.ch>
-In-Reply-To: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-References: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 23 Sep 2021 23:58:35 +0200
-Subject: [PATCH 4/5] nvme: Use pointer for CPU addressed buffers
-
-Pass buffers which use CPU addressing as void pointers. This aligns with
-DMA APIs which use void pointers as argument. It will avoid unnecessary
-type casts when adding support bus address translations.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/nvme/nvme.c      | 50 ++++++++++++++++++++--------------------
- drivers/nvme/nvme_show.c |  4 ++--
- include/nvme.h           | 12 +++++-----
- 3 files changed, 33 insertions(+), 33 deletions(-)
-
-diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
-index 1601651449..6ab94ada7e 100644
---- a/drivers/nvme/nvme.c
-+++ b/drivers/nvme/nvme.c
-@@ -74,11 +74,11 @@ static int nvme_wait_ready(struct nvme_dev *dev, bool enabled)
- }
- 
- static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
--			   int total_len, u64 dma_addr)
-+			   int total_len, void *buffer)
- {
- 	const u32 page_size = dev->page_size;
- 	const u32 prps_per_page = (page_size >> 3) - 1;
--	int offset = dma_addr & (page_size - 1);
-+	int offset = (uintptr_t)buffer & (page_size - 1);
- 	u64 *prp_pool;
- 	int length = total_len;
- 	int i, nprps;
-@@ -92,10 +92,10 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 	}
- 
- 	if (length)
--		dma_addr += (page_size - offset);
-+		buffer += (page_size - offset);
- 
- 	if (length <= page_size) {
--		*prp2 = dma_addr;
-+		*prp2 = (u64)buffer;
- 		return 0;
- 	}
- 
-@@ -125,11 +125,11 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 			i = 0;
- 			prp_pool += page_size;
- 		}
--		*(prp_pool + i++) = cpu_to_le64(dma_addr);
--		dma_addr += page_size;
-+		*(prp_pool + i++) = cpu_to_le64((u64)buffer);
-+		buffer += page_size;
- 		nprps--;
- 	}
--	*prp2 = (ulong)dev->prp_pool;
-+	*prp2 = (u64)dev->prp_pool;
- 
- 	flush_dcache_range((ulong)dev->prp_pool, (ulong)dev->prp_pool +
- 			   dev->prp_entry_num * sizeof(u64));
-@@ -450,42 +450,42 @@ static int nvme_alloc_sq(struct nvme_dev *dev, u16 qid,
- }
- 
- int nvme_identify(struct nvme_dev *dev, unsigned nsid,
--		  unsigned cns, dma_addr_t dma_addr)
-+		  unsigned int cns, void *buffer)
- {
- 	struct nvme_command c;
- 	u32 page_size = dev->page_size;
--	int offset = dma_addr & (page_size - 1);
-+	int offset = (uintptr_t)buffer & (page_size - 1);
- 	int length = sizeof(struct nvme_id_ctrl);
- 	int ret;
- 
- 	memset(&c, 0, sizeof(c));
- 	c.identify.opcode = nvme_admin_identify;
- 	c.identify.nsid = cpu_to_le32(nsid);
--	c.identify.prp1 = cpu_to_le64(dma_addr);
-+	c.identify.prp1 = cpu_to_le64((u64)buffer);
- 
- 	length -= (page_size - offset);
- 	if (length <= 0) {
- 		c.identify.prp2 = 0;
- 	} else {
--		dma_addr += (page_size - offset);
--		c.identify.prp2 = cpu_to_le64(dma_addr);
-+		buffer += (page_size - offset);
-+		c.identify.prp2 = cpu_to_le64((u64)buffer);
- 	}
- 
- 	c.identify.cns = cpu_to_le32(cns);
- 
--	invalidate_dcache_range(dma_addr,
--				dma_addr + sizeof(struct nvme_id_ctrl));
-+	invalidate_dcache_range((uintptr_t)buffer,
-+				(uintptr_t)buffer + sizeof(struct nvme_id_ctrl));
- 
- 	ret = nvme_submit_admin_cmd(dev, &c, NULL);
- 	if (!ret)
--		invalidate_dcache_range(dma_addr,
--					dma_addr + sizeof(struct nvme_id_ctrl));
-+		invalidate_dcache_range((uintptr_t)buffer,
-+					(uintptr_t)buffer + sizeof(struct nvme_id_ctrl));
- 
- 	return ret;
- }
- 
- int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
--		      dma_addr_t dma_addr, u32 *result)
-+		      void *buffer, u32 *result)
- {
- 	struct nvme_command c;
- 	int ret;
-@@ -493,7 +493,7 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
- 	memset(&c, 0, sizeof(c));
- 	c.features.opcode = nvme_admin_get_features;
- 	c.features.nsid = cpu_to_le32(nsid);
--	c.features.prp1 = cpu_to_le64(dma_addr);
-+	c.features.prp1 = cpu_to_le64((u64)buffer);
- 	c.features.fid = cpu_to_le32(fid);
- 
- 	ret = nvme_submit_admin_cmd(dev, &c, result);
-@@ -513,13 +513,13 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
- }
- 
- int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
--		      dma_addr_t dma_addr, u32 *result)
-+		      void *buffer, u32 *result)
- {
- 	struct nvme_command c;
- 
- 	memset(&c, 0, sizeof(c));
- 	c.features.opcode = nvme_admin_set_features;
--	c.features.prp1 = cpu_to_le64(dma_addr);
-+	c.features.prp1 = cpu_to_le64((u64)buffer);
- 	c.features.fid = cpu_to_le32(fid);
- 	c.features.dword11 = cpu_to_le32(dword11);
- 
-@@ -570,7 +570,7 @@ static int nvme_set_queue_count(struct nvme_dev *dev, int count)
- 	u32 q_count = (count - 1) | ((count - 1) << 16);
- 
- 	status = nvme_set_features(dev, NVME_FEAT_NUM_QUEUES,
--			q_count, 0, &result);
-+			q_count, NULL, &result);
- 
- 	if (status < 0)
- 		return status;
-@@ -622,7 +622,7 @@ static int nvme_get_info_from_identify(struct nvme_dev *dev)
- 	if (!ctrl)
- 		return -ENOMEM;
- 
--	ret = nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl);
-+	ret = nvme_identify(dev, 0, 1, ctrl);
- 	if (ret) {
- 		free(ctrl);
- 		return -EIO;
-@@ -708,7 +708,7 @@ static int nvme_blk_probe(struct udevice *udev)
- 	ns->dev = ndev;
- 	/* extract the namespace id from the block device name */
- 	ns->ns_id = trailing_strtol(udev->name);
--	if (nvme_identify(ndev, ns->ns_id, 0, (dma_addr_t)(long)id)) {
-+	if (nvme_identify(ndev, ns->ns_id, 0, id)) {
- 		free(id);
- 		return -EIO;
- 	}
-@@ -743,7 +743,7 @@ static ulong nvme_blk_rw(struct udevice *udev, lbaint_t blknr,
- 	u64 prp2;
- 	u64 total_len = blkcnt << desc->log2blksz;
- 	u64 temp_len = total_len;
--	uintptr_t temp_buffer = (uintptr_t)buffer;
-+	void *temp_buffer = buffer;
- 
- 	u64 slba = blknr;
- 	u16 lbas = 1 << (dev->max_transfer_shift - ns->lba_shift);
-@@ -890,7 +890,7 @@ static int nvme_probe(struct udevice *udev)
- 		char name[20];
- 
- 		memset(id, 0, sizeof(*id));
--		if (nvme_identify(ndev, i, 0, (dma_addr_t)(long)id)) {
-+		if (nvme_identify(ndev, i, 0, id)) {
- 			ret = -EIO;
- 			goto free_id;
- 		}
-diff --git a/drivers/nvme/nvme_show.c b/drivers/nvme/nvme_show.c
-index 15e459da1a..c30adfada5 100644
---- a/drivers/nvme/nvme_show.c
-+++ b/drivers/nvme/nvme_show.c
-@@ -111,14 +111,14 @@ int nvme_print_info(struct udevice *udev)
- 	ALLOC_CACHE_ALIGN_BUFFER(char, buf_ctrl, sizeof(struct nvme_id_ctrl));
- 	struct nvme_id_ctrl *ctrl = (struct nvme_id_ctrl *)buf_ctrl;
- 
--	if (nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl))
-+	if (nvme_identify(dev, 0, 1, ctrl))
- 		return -EIO;
- 
- 	print_optional_admin_cmd(le16_to_cpu(ctrl->oacs), ns->devnum);
- 	print_optional_nvm_cmd(le16_to_cpu(ctrl->oncs), ns->devnum);
- 	print_format_nvme_attributes(ctrl->fna, ns->devnum);
- 
--	if (nvme_identify(dev, ns->ns_id, 0, (dma_addr_t)(long)id))
-+	if (nvme_identify(dev, ns->ns_id, 0, id))
- 		return -EIO;
- 
- 	print_formats(id, ns);
-diff --git a/include/nvme.h b/include/nvme.h
-index 2cdf8ce320..8ff823cd81 100644
---- a/include/nvme.h
-+++ b/include/nvme.h
-@@ -18,12 +18,12 @@ struct nvme_dev;
-  * @dev:	NVMe controller device
-  * @nsid:	0 for controller, namespace id for namespace to identify
-  * @cns:	1 for controller, 0 for namespace
-- * @dma_addr:	dma buffer address to store the identify result
-+ * @buffer:	dma buffer address to store the identify result
-  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
-  *		-EIO on command execution fails
-  */
- int nvme_identify(struct nvme_dev *dev, unsigned nsid,
--		  unsigned cns, dma_addr_t dma_addr);
-+		  unsigned int cns, void *buffer);
- 
- /**
-  * nvme_get_features - retrieve the attributes of the feature specified
-@@ -33,13 +33,13 @@ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
-  * @dev:	NVMe controller device
-  * @fid:	feature id to provide data
-  * @nsid:	namespace id the command applies to
-- * @dma_addr:	data structure used as part of the specified feature
-+ * @buffer:	data structure used as part of the specified feature
-  * @result:	command-specific result in the completion queue entry
-  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
-  *		-EIO on command execution fails
-  */
- int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
--		      dma_addr_t dma_addr, u32 *result);
-+		      void *buffer, u32 *result);
- 
- /**
-  * nvme_set_features - specify the attributes of the feature indicated
-@@ -49,13 +49,13 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
-  * @dev:	NVMe controller device
-  * @fid:	feature id to provide data
-  * @dword11:	command-specific input parameter
-- * @dma_addr:	data structure used as part of the specified feature
-+ * @buffer:	data structure used as part of the specified feature
-  * @result:	command-specific result in the completion queue entry
-  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
-  *		-EIO on command execution fails
-  */
- int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
--		      dma_addr_t dma_addr, u32 *result);
-+		      void *buffer, u32 *result);
- 
- /**
-  * nvme_scan_namespace - scan all namespaces attached to NVMe controllers
--- 
-2.36.0
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch b/pkgs/misc/uboot/rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
new file mode 100644
index 000000000000..bee1422e0e06
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
@@ -0,0 +1,65 @@
+From f014611eb8b2ff2b46c9065ee354ca872a019273 Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 14 Apr 2022 12:18:41 +0200
+Subject: [PATCH 5/8] drivers: bcm283x: allow to spawn any PL011 UART
+
+The current code checks pinmux for the first PL011 only. Raspberry Pi 4
+has multiple PL011 UARTs. This code prevents probing of other UARTs in
+case the first PL011 UART is not active.
+
+Furthermore, U-Boot supports pinmuxing, hence the pins should be muxed
+at this point anyway. Drop the check entirly.
+
+This allows to use other UARTs as stdout paths (e.g. stdout-path =
+"serial5:115200n8").
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/serial/serial_bcm283x_pl011.c | 27 ---------------------------
+ 1 file changed, 27 deletions(-)
+
+diff --git a/drivers/serial/serial_bcm283x_pl011.c b/drivers/serial/serial_bcm283x_pl011.c
+index 182274036c..98628e1ca4 100644
+--- a/drivers/serial/serial_bcm283x_pl011.c
++++ b/drivers/serial/serial_bcm283x_pl011.c
+@@ -11,37 +11,10 @@
+ #include <serial.h>
+ #include "serial_pl01x_internal.h"
+ 
+-/*
+- * Check if this serial device is muxed
+- *
+- * The serial device will only work properly if it has been muxed to the serial
+- * pins by firmware. Check whether that happened here.
+- *
+- * @return true if serial device is muxed, false if not
+- */
+-static bool bcm283x_is_serial_muxed(void)
+-{
+-	int serial_gpio = 15;
+-	struct udevice *dev;
+-
+-	if (uclass_first_device(UCLASS_PINCTRL, &dev) || !dev)
+-		return false;
+-
+-	if (pinctrl_get_gpio_mux(dev, 0, serial_gpio) != BCM2835_GPIO_ALT0)
+-		return false;
+-
+-	return true;
+-}
+-
+ static int bcm283x_pl011_serial_probe(struct udevice *dev)
+ {
+-	struct pl01x_serial_plat *plat = dev_get_plat(dev);
+ 	int ret;
+ 
+-	/* Don't spawn the device if it's not muxed */
+-	if (!bcm283x_is_serial_muxed())
+-		return -ENODEV;
+-
+ 	/*
+ 	 * Read the ofdata here rather than in an of_to_plat() method
+ 	 * since we need the soc simple-bus to be probed so that the 'ranges'
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0005-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch b/pkgs/misc/uboot/rpi-cm4/0005-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
deleted file mode 100644
index cf25242c6caf..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0005-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
+++ /dev/null
@@ -1,198 +0,0 @@
-From c4736c35141e519d15430660e17c274e142e886d Mon Sep 17 00:00:00 2001
-Message-Id: <c4736c35141e519d15430660e17c274e142e886d.1650924333.git.stefan@agner.ch>
-In-Reply-To: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-References: <78704bc154d695ee16fdf8396f4d60b740190014.1650924333.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Fri, 24 Sep 2021 00:27:39 +0200
-Subject: [PATCH 5/5] nvme: translate virtual addresses into the bus's address
- space
-
-So far we've been content with passing physical/CPU addresses when
-configuring memory addresses into NVMe controllers, but not all
-platforms have buses with transparent mappings. Specifically the
-Raspberry Pi 4 might introduce an offset to memory accesses incoming
-from its PCIe port.
-
-Introduce nvme_virt_to_bus() and nvme_bus_to_virt() to cater with these
-limitations, and make sure we don't break non DM users.
-For devices where PCIe's view of host memory doesn't match the memory
-as seen by the CPU.
-
-A similar change has been introduced for XHCI controller with
-commit 1a474559d90a ("xhci: translate virtual addresses into the bus's
-address space").
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/nvme/nvme.c | 32 ++++++++++++++++++--------------
- drivers/nvme/nvme.h | 15 +++++++++++++++
- 2 files changed, 33 insertions(+), 14 deletions(-)
-
-diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
-index 6ab94ada7e..dd190bd654 100644
---- a/drivers/nvme/nvme.c
-+++ b/drivers/nvme/nvme.c
-@@ -95,7 +95,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 		buffer += (page_size - offset);
- 
- 	if (length <= page_size) {
--		*prp2 = (u64)buffer;
-+		*prp2 = nvme_virt_to_bus(dev, buffer);
- 		return 0;
- 	}
- 
-@@ -120,16 +120,16 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
- 	i = 0;
- 	while (nprps) {
- 		if (i == prps_per_page) {
--			u64 next_prp_list = (u64)prp_pool + page_size;
--			*(prp_pool + i) = cpu_to_le64(next_prp_list);
-+			u64 next = nvme_virt_to_bus(dev, prp_pool + page_size);
-+			*(prp_pool + i) = cpu_to_le64(next);
- 			i = 0;
- 			prp_pool += page_size;
- 		}
--		*(prp_pool + i++) = cpu_to_le64((u64)buffer);
-+		*(prp_pool + i++) = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
- 		buffer += page_size;
- 		nprps--;
- 	}
--	*prp2 = (u64)dev->prp_pool;
-+	*prp2 = nvme_virt_to_bus(dev, dev->prp_pool);
- 
- 	flush_dcache_range((ulong)dev->prp_pool, (ulong)dev->prp_pool +
- 			   dev->prp_entry_num * sizeof(u64));
-@@ -356,6 +356,7 @@ static int nvme_configure_admin_queue(struct nvme_dev *dev)
- 	int result;
- 	u32 aqa;
- 	u64 cap = dev->cap;
-+	u64 dma_addr;
- 	struct nvme_queue *nvmeq;
- 	/* most architectures use 4KB as the page size */
- 	unsigned page_shift = 12;
-@@ -396,8 +397,10 @@ static int nvme_configure_admin_queue(struct nvme_dev *dev)
- 	dev->ctrl_config |= NVME_CC_IOSQES | NVME_CC_IOCQES;
- 
- 	writel(aqa, &dev->bar->aqa);
--	nvme_writeq((ulong)nvmeq->sq_cmds, &dev->bar->asq);
--	nvme_writeq((ulong)nvmeq->cqes, &dev->bar->acq);
-+	dma_addr = nvme_virt_to_bus(dev, nvmeq->sq_cmds);
-+	nvme_writeq(dma_addr, &dev->bar->asq);
-+	dma_addr = nvme_virt_to_bus(dev, nvmeq->cqes);
-+	nvme_writeq(dma_addr, &dev->bar->acq);
- 
- 	result = nvme_enable_ctrl(dev);
- 	if (result)
-@@ -423,7 +426,7 @@ static int nvme_alloc_cq(struct nvme_dev *dev, u16 qid,
- 
- 	memset(&c, 0, sizeof(c));
- 	c.create_cq.opcode = nvme_admin_create_cq;
--	c.create_cq.prp1 = cpu_to_le64((ulong)nvmeq->cqes);
-+	c.create_cq.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, nvmeq->cqes));
- 	c.create_cq.cqid = cpu_to_le16(qid);
- 	c.create_cq.qsize = cpu_to_le16(nvmeq->q_depth - 1);
- 	c.create_cq.cq_flags = cpu_to_le16(flags);
-@@ -440,7 +443,7 @@ static int nvme_alloc_sq(struct nvme_dev *dev, u16 qid,
- 
- 	memset(&c, 0, sizeof(c));
- 	c.create_sq.opcode = nvme_admin_create_sq;
--	c.create_sq.prp1 = cpu_to_le64((ulong)nvmeq->sq_cmds);
-+	c.create_sq.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, nvmeq->sq_cmds));
- 	c.create_sq.sqid = cpu_to_le16(qid);
- 	c.create_sq.qsize = cpu_to_le16(nvmeq->q_depth - 1);
- 	c.create_sq.sq_flags = cpu_to_le16(flags);
-@@ -461,14 +464,14 @@ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
- 	memset(&c, 0, sizeof(c));
- 	c.identify.opcode = nvme_admin_identify;
- 	c.identify.nsid = cpu_to_le32(nsid);
--	c.identify.prp1 = cpu_to_le64((u64)buffer);
-+	c.identify.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
- 
- 	length -= (page_size - offset);
- 	if (length <= 0) {
- 		c.identify.prp2 = 0;
- 	} else {
- 		buffer += (page_size - offset);
--		c.identify.prp2 = cpu_to_le64((u64)buffer);
-+		c.identify.prp2 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
- 	}
- 
- 	c.identify.cns = cpu_to_le32(cns);
-@@ -493,7 +496,7 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
- 	memset(&c, 0, sizeof(c));
- 	c.features.opcode = nvme_admin_get_features;
- 	c.features.nsid = cpu_to_le32(nsid);
--	c.features.prp1 = cpu_to_le64((u64)buffer);
-+	c.features.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
- 	c.features.fid = cpu_to_le32(fid);
- 
- 	ret = nvme_submit_admin_cmd(dev, &c, result);
-@@ -519,7 +522,7 @@ int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
- 
- 	memset(&c, 0, sizeof(c));
- 	c.features.opcode = nvme_admin_set_features;
--	c.features.prp1 = cpu_to_le64((u64)buffer);
-+	c.features.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
- 	c.features.fid = cpu_to_le32(fid);
- 	c.features.dword11 = cpu_to_le32(dword11);
- 
-@@ -776,7 +779,7 @@ static ulong nvme_blk_rw(struct udevice *udev, lbaint_t blknr,
- 		c.rw.slba = cpu_to_le64(slba);
- 		slba += lbas;
- 		c.rw.length = cpu_to_le16(lbas - 1);
--		c.rw.prp1 = cpu_to_le64(temp_buffer);
-+		c.rw.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, temp_buffer));
- 		c.rw.prp2 = cpu_to_le64(prp2);
- 		status = nvme_submit_sync_cmd(dev->queues[NVME_IO_Q],
- 				&c, NULL, IO_TIMEOUT);
-@@ -835,6 +838,7 @@ static int nvme_probe(struct udevice *udev)
- 	struct nvme_id_ns *id;
- 
- 	ndev->instance = trailing_strtol(udev->name);
-+	ndev->dev = udev->parent;
- 
- 	INIT_LIST_HEAD(&ndev->namespaces);
- 	ndev->bar = dm_pci_map_bar(udev, PCI_BASE_ADDRESS_0,
-diff --git a/drivers/nvme/nvme.h b/drivers/nvme/nvme.h
-index c6aae4da5d..31e6899bca 100644
---- a/drivers/nvme/nvme.h
-+++ b/drivers/nvme/nvme.h
-@@ -7,8 +7,15 @@
- #ifndef __DRIVER_NVME_H__
- #define __DRIVER_NVME_H__
- 
-+#include <phys2bus.h>
- #include <asm/io.h>
- 
-+#if CONFIG_IS_ENABLED(DM_USB)
-+#define nvme_to_dev(_dev)     _dev->dev
-+#else
-+#define nvme_to_dev(_dev)     NULL
-+#endif
-+
- struct nvme_id_power_state {
- 	__le16			max_power;	/* centiwatts */
- 	__u8			rsvd2;
-@@ -596,6 +603,9 @@ enum {
- 
- /* Represents an NVM Express device. Each nvme_dev is a PCI function. */
- struct nvme_dev {
-+#if CONFIG_IS_ENABLED(DM_USB)
-+	struct udevice *dev;
-+#endif
- 	struct list_head node;
- 	struct nvme_queue **queues;
- 	u32 __iomem *dbs;
-@@ -635,4 +645,9 @@ struct nvme_ns {
- 	u8 flbas;
- };
- 
-+static inline dma_addr_t nvme_virt_to_bus(struct nvme_dev *dev, void *addr)
-+{
-+	return dev_phys_to_bus(nvme_to_dev(dev), virt_to_phys(addr));
-+}
-+
- #endif /* __DRIVER_NVME_H__ */
--- 
-2.36.0
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0005-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch b/pkgs/misc/uboot/rpi-cm4/0005-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
deleted file mode 100644
index bf2d8475dc01..000000000000
--- a/pkgs/misc/uboot/rpi-cm4/0005-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From b00922ee48987ef91f0ca2aa3a66ad22c6c83d57 Mon Sep 17 00:00:00 2001
-Message-Id: <b00922ee48987ef91f0ca2aa3a66ad22c6c83d57.1645627172.git.stefan@agner.ch>
-In-Reply-To: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-References: <24b77460dbfa2497ceb7a1611bf28b6eb88a1d74.1645627172.git.stefan@agner.ch>
-From: Stefan Agner <stefan@agner.ch>
-Date: Thu, 7 Oct 2021 12:02:39 +0200
-Subject: [PATCH 5/5] usb: xhci-brcm: Make driver compatible with downstream
- device tree
-
-The downstream device tree uses just "generic-xhci" as compatible
-string. Use this string to make U-Boot work with the downstream Kernel.
-
-Signed-off-by: Stefan Agner <stefan@agner.ch>
----
- drivers/usb/host/xhci-brcm.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/drivers/usb/host/xhci-brcm.c b/drivers/usb/host/xhci-brcm.c
-index fe17924028..0c6938187b 100644
---- a/drivers/usb/host/xhci-brcm.c
-+++ b/drivers/usb/host/xhci-brcm.c
-@@ -82,7 +82,7 @@ static int xhci_brcm_deregister(struct udevice *dev)
- }
- 
- static const struct udevice_id xhci_brcm_ids[] = {
--	{ .compatible = "brcm,generic-xhci" },
-+	{ .compatible = "generic-xhci" },
- 	{ }
- };
- 
--- 
-2.35.1
-
diff --git a/pkgs/misc/uboot/rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch b/pkgs/misc/uboot/rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
new file mode 100644
index 000000000000..3ac635933f17
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
@@ -0,0 +1,48 @@
+From 313fb277fae1c8687e93772663e37108363e9e7d Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 23 Sep 2021 23:52:44 +0200
+Subject: [PATCH 6/8] nvme: improve readability of nvme_setup_prps()
+
+Improve readability by introducing consts, reuse consts where
+appropriate and adding variables with discriptive name.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/nvme/nvme.c | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
+index 3bda491e12..1601651449 100644
+--- a/drivers/nvme/nvme.c
++++ b/drivers/nvme/nvme.c
+@@ -76,12 +76,12 @@ static int nvme_wait_ready(struct nvme_dev *dev, bool enabled)
+ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 			   int total_len, u64 dma_addr)
+ {
+-	u32 page_size = dev->page_size;
++	const u32 page_size = dev->page_size;
++	const u32 prps_per_page = (page_size >> 3) - 1;
+ 	int offset = dma_addr & (page_size - 1);
+ 	u64 *prp_pool;
+ 	int length = total_len;
+ 	int i, nprps;
+-	u32 prps_per_page = (page_size >> 3) - 1;
+ 	u32 num_pages;
+ 
+ 	length -= (page_size - offset);
+@@ -119,9 +119,9 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 	prp_pool = dev->prp_pool;
+ 	i = 0;
+ 	while (nprps) {
+-		if (i == ((page_size >> 3) - 1)) {
+-			*(prp_pool + i) = cpu_to_le64((ulong)prp_pool +
+-					page_size);
++		if (i == prps_per_page) {
++			u64 next_prp_list = (u64)prp_pool + page_size;
++			*(prp_pool + i) = cpu_to_le64(next_prp_list);
+ 			i = 0;
+ 			prp_pool += page_size;
+ 		}
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch b/pkgs/misc/uboot/rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
new file mode 100644
index 000000000000..5b97f4717908
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
@@ -0,0 +1,260 @@
+From fa2fff362077ed6939659b9d5a42ae38cb2c9e24 Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Thu, 23 Sep 2021 23:58:35 +0200
+Subject: [PATCH 7/8] nvme: Use pointer for CPU addressed buffers
+
+Pass buffers which use CPU addressing as void pointers. This aligns with
+DMA APIs which use void pointers as argument. It will avoid unnecessary
+type casts when adding support bus address translations.
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/nvme/nvme.c      | 50 ++++++++++++++++++++--------------------
+ drivers/nvme/nvme_show.c |  4 ++--
+ include/nvme.h           | 12 +++++-----
+ 3 files changed, 33 insertions(+), 33 deletions(-)
+
+diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
+index 1601651449..6ab94ada7e 100644
+--- a/drivers/nvme/nvme.c
++++ b/drivers/nvme/nvme.c
+@@ -74,11 +74,11 @@ static int nvme_wait_ready(struct nvme_dev *dev, bool enabled)
+ }
+ 
+ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+-			   int total_len, u64 dma_addr)
++			   int total_len, void *buffer)
+ {
+ 	const u32 page_size = dev->page_size;
+ 	const u32 prps_per_page = (page_size >> 3) - 1;
+-	int offset = dma_addr & (page_size - 1);
++	int offset = (uintptr_t)buffer & (page_size - 1);
+ 	u64 *prp_pool;
+ 	int length = total_len;
+ 	int i, nprps;
+@@ -92,10 +92,10 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 	}
+ 
+ 	if (length)
+-		dma_addr += (page_size - offset);
++		buffer += (page_size - offset);
+ 
+ 	if (length <= page_size) {
+-		*prp2 = dma_addr;
++		*prp2 = (u64)buffer;
+ 		return 0;
+ 	}
+ 
+@@ -125,11 +125,11 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 			i = 0;
+ 			prp_pool += page_size;
+ 		}
+-		*(prp_pool + i++) = cpu_to_le64(dma_addr);
+-		dma_addr += page_size;
++		*(prp_pool + i++) = cpu_to_le64((u64)buffer);
++		buffer += page_size;
+ 		nprps--;
+ 	}
+-	*prp2 = (ulong)dev->prp_pool;
++	*prp2 = (u64)dev->prp_pool;
+ 
+ 	flush_dcache_range((ulong)dev->prp_pool, (ulong)dev->prp_pool +
+ 			   dev->prp_entry_num * sizeof(u64));
+@@ -450,42 +450,42 @@ static int nvme_alloc_sq(struct nvme_dev *dev, u16 qid,
+ }
+ 
+ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
+-		  unsigned cns, dma_addr_t dma_addr)
++		  unsigned int cns, void *buffer)
+ {
+ 	struct nvme_command c;
+ 	u32 page_size = dev->page_size;
+-	int offset = dma_addr & (page_size - 1);
++	int offset = (uintptr_t)buffer & (page_size - 1);
+ 	int length = sizeof(struct nvme_id_ctrl);
+ 	int ret;
+ 
+ 	memset(&c, 0, sizeof(c));
+ 	c.identify.opcode = nvme_admin_identify;
+ 	c.identify.nsid = cpu_to_le32(nsid);
+-	c.identify.prp1 = cpu_to_le64(dma_addr);
++	c.identify.prp1 = cpu_to_le64((u64)buffer);
+ 
+ 	length -= (page_size - offset);
+ 	if (length <= 0) {
+ 		c.identify.prp2 = 0;
+ 	} else {
+-		dma_addr += (page_size - offset);
+-		c.identify.prp2 = cpu_to_le64(dma_addr);
++		buffer += (page_size - offset);
++		c.identify.prp2 = cpu_to_le64((u64)buffer);
+ 	}
+ 
+ 	c.identify.cns = cpu_to_le32(cns);
+ 
+-	invalidate_dcache_range(dma_addr,
+-				dma_addr + sizeof(struct nvme_id_ctrl));
++	invalidate_dcache_range((uintptr_t)buffer,
++				(uintptr_t)buffer + sizeof(struct nvme_id_ctrl));
+ 
+ 	ret = nvme_submit_admin_cmd(dev, &c, NULL);
+ 	if (!ret)
+-		invalidate_dcache_range(dma_addr,
+-					dma_addr + sizeof(struct nvme_id_ctrl));
++		invalidate_dcache_range((uintptr_t)buffer,
++					(uintptr_t)buffer + sizeof(struct nvme_id_ctrl));
+ 
+ 	return ret;
+ }
+ 
+ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+-		      dma_addr_t dma_addr, u32 *result)
++		      void *buffer, u32 *result)
+ {
+ 	struct nvme_command c;
+ 	int ret;
+@@ -493,7 +493,7 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+ 	memset(&c, 0, sizeof(c));
+ 	c.features.opcode = nvme_admin_get_features;
+ 	c.features.nsid = cpu_to_le32(nsid);
+-	c.features.prp1 = cpu_to_le64(dma_addr);
++	c.features.prp1 = cpu_to_le64((u64)buffer);
+ 	c.features.fid = cpu_to_le32(fid);
+ 
+ 	ret = nvme_submit_admin_cmd(dev, &c, result);
+@@ -513,13 +513,13 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+ }
+ 
+ int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
+-		      dma_addr_t dma_addr, u32 *result)
++		      void *buffer, u32 *result)
+ {
+ 	struct nvme_command c;
+ 
+ 	memset(&c, 0, sizeof(c));
+ 	c.features.opcode = nvme_admin_set_features;
+-	c.features.prp1 = cpu_to_le64(dma_addr);
++	c.features.prp1 = cpu_to_le64((u64)buffer);
+ 	c.features.fid = cpu_to_le32(fid);
+ 	c.features.dword11 = cpu_to_le32(dword11);
+ 
+@@ -570,7 +570,7 @@ static int nvme_set_queue_count(struct nvme_dev *dev, int count)
+ 	u32 q_count = (count - 1) | ((count - 1) << 16);
+ 
+ 	status = nvme_set_features(dev, NVME_FEAT_NUM_QUEUES,
+-			q_count, 0, &result);
++			q_count, NULL, &result);
+ 
+ 	if (status < 0)
+ 		return status;
+@@ -622,7 +622,7 @@ static int nvme_get_info_from_identify(struct nvme_dev *dev)
+ 	if (!ctrl)
+ 		return -ENOMEM;
+ 
+-	ret = nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl);
++	ret = nvme_identify(dev, 0, 1, ctrl);
+ 	if (ret) {
+ 		free(ctrl);
+ 		return -EIO;
+@@ -708,7 +708,7 @@ static int nvme_blk_probe(struct udevice *udev)
+ 	ns->dev = ndev;
+ 	/* extract the namespace id from the block device name */
+ 	ns->ns_id = trailing_strtol(udev->name);
+-	if (nvme_identify(ndev, ns->ns_id, 0, (dma_addr_t)(long)id)) {
++	if (nvme_identify(ndev, ns->ns_id, 0, id)) {
+ 		free(id);
+ 		return -EIO;
+ 	}
+@@ -743,7 +743,7 @@ static ulong nvme_blk_rw(struct udevice *udev, lbaint_t blknr,
+ 	u64 prp2;
+ 	u64 total_len = blkcnt << desc->log2blksz;
+ 	u64 temp_len = total_len;
+-	uintptr_t temp_buffer = (uintptr_t)buffer;
++	void *temp_buffer = buffer;
+ 
+ 	u64 slba = blknr;
+ 	u16 lbas = 1 << (dev->max_transfer_shift - ns->lba_shift);
+@@ -890,7 +890,7 @@ static int nvme_probe(struct udevice *udev)
+ 		char name[20];
+ 
+ 		memset(id, 0, sizeof(*id));
+-		if (nvme_identify(ndev, i, 0, (dma_addr_t)(long)id)) {
++		if (nvme_identify(ndev, i, 0, id)) {
+ 			ret = -EIO;
+ 			goto free_id;
+ 		}
+diff --git a/drivers/nvme/nvme_show.c b/drivers/nvme/nvme_show.c
+index 15e459da1a..c30adfada5 100644
+--- a/drivers/nvme/nvme_show.c
++++ b/drivers/nvme/nvme_show.c
+@@ -111,14 +111,14 @@ int nvme_print_info(struct udevice *udev)
+ 	ALLOC_CACHE_ALIGN_BUFFER(char, buf_ctrl, sizeof(struct nvme_id_ctrl));
+ 	struct nvme_id_ctrl *ctrl = (struct nvme_id_ctrl *)buf_ctrl;
+ 
+-	if (nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl))
++	if (nvme_identify(dev, 0, 1, ctrl))
+ 		return -EIO;
+ 
+ 	print_optional_admin_cmd(le16_to_cpu(ctrl->oacs), ns->devnum);
+ 	print_optional_nvm_cmd(le16_to_cpu(ctrl->oncs), ns->devnum);
+ 	print_format_nvme_attributes(ctrl->fna, ns->devnum);
+ 
+-	if (nvme_identify(dev, ns->ns_id, 0, (dma_addr_t)(long)id))
++	if (nvme_identify(dev, ns->ns_id, 0, id))
+ 		return -EIO;
+ 
+ 	print_formats(id, ns);
+diff --git a/include/nvme.h b/include/nvme.h
+index 2cdf8ce320..8ff823cd81 100644
+--- a/include/nvme.h
++++ b/include/nvme.h
+@@ -18,12 +18,12 @@ struct nvme_dev;
+  * @dev:	NVMe controller device
+  * @nsid:	0 for controller, namespace id for namespace to identify
+  * @cns:	1 for controller, 0 for namespace
+- * @dma_addr:	dma buffer address to store the identify result
++ * @buffer:	dma buffer address to store the identify result
+  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
+  *		-EIO on command execution fails
+  */
+ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
+-		  unsigned cns, dma_addr_t dma_addr);
++		  unsigned int cns, void *buffer);
+ 
+ /**
+  * nvme_get_features - retrieve the attributes of the feature specified
+@@ -33,13 +33,13 @@ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
+  * @dev:	NVMe controller device
+  * @fid:	feature id to provide data
+  * @nsid:	namespace id the command applies to
+- * @dma_addr:	data structure used as part of the specified feature
++ * @buffer:	data structure used as part of the specified feature
+  * @result:	command-specific result in the completion queue entry
+  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
+  *		-EIO on command execution fails
+  */
+ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+-		      dma_addr_t dma_addr, u32 *result);
++		      void *buffer, u32 *result);
+ 
+ /**
+  * nvme_set_features - specify the attributes of the feature indicated
+@@ -49,13 +49,13 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+  * @dev:	NVMe controller device
+  * @fid:	feature id to provide data
+  * @dword11:	command-specific input parameter
+- * @dma_addr:	data structure used as part of the specified feature
++ * @buffer:	data structure used as part of the specified feature
+  * @result:	command-specific result in the completion queue entry
+  * @return:	0 on success, -ETIMEDOUT on command execution timeout,
+  *		-EIO on command execution fails
+  */
+ int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
+-		      dma_addr_t dma_addr, u32 *result);
++		      void *buffer, u32 *result);
+ 
+ /**
+  * nvme_scan_namespace - scan all namespaces attached to NVMe controllers
+-- 
+2.35.3
+
diff --git a/pkgs/misc/uboot/rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch b/pkgs/misc/uboot/rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
new file mode 100644
index 000000000000..fcb9c5311780
--- /dev/null
+++ b/pkgs/misc/uboot/rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
@@ -0,0 +1,195 @@
+From e3c3029de7f7e60e9f0aedd99a8eaf76ed7214ea Mon Sep 17 00:00:00 2001
+From: Stefan Agner <stefan@agner.ch>
+Date: Fri, 24 Sep 2021 00:27:39 +0200
+Subject: [PATCH 8/8] nvme: translate virtual addresses into the bus's address
+ space
+
+So far we've been content with passing physical/CPU addresses when
+configuring memory addresses into NVMe controllers, but not all
+platforms have buses with transparent mappings. Specifically the
+Raspberry Pi 4 might introduce an offset to memory accesses incoming
+from its PCIe port.
+
+Introduce nvme_virt_to_bus() and nvme_bus_to_virt() to cater with these
+limitations, and make sure we don't break non DM users.
+For devices where PCIe's view of host memory doesn't match the memory
+as seen by the CPU.
+
+A similar change has been introduced for XHCI controller with
+commit 1a474559d90a ("xhci: translate virtual addresses into the bus's
+address space").
+
+Signed-off-by: Stefan Agner <stefan@agner.ch>
+---
+ drivers/nvme/nvme.c | 32 ++++++++++++++++++--------------
+ drivers/nvme/nvme.h | 15 +++++++++++++++
+ 2 files changed, 33 insertions(+), 14 deletions(-)
+
+diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
+index 6ab94ada7e..dd190bd654 100644
+--- a/drivers/nvme/nvme.c
++++ b/drivers/nvme/nvme.c
+@@ -95,7 +95,7 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 		buffer += (page_size - offset);
+ 
+ 	if (length <= page_size) {
+-		*prp2 = (u64)buffer;
++		*prp2 = nvme_virt_to_bus(dev, buffer);
+ 		return 0;
+ 	}
+ 
+@@ -120,16 +120,16 @@ static int nvme_setup_prps(struct nvme_dev *dev, u64 *prp2,
+ 	i = 0;
+ 	while (nprps) {
+ 		if (i == prps_per_page) {
+-			u64 next_prp_list = (u64)prp_pool + page_size;
+-			*(prp_pool + i) = cpu_to_le64(next_prp_list);
++			u64 next = nvme_virt_to_bus(dev, prp_pool + page_size);
++			*(prp_pool + i) = cpu_to_le64(next);
+ 			i = 0;
+ 			prp_pool += page_size;
+ 		}
+-		*(prp_pool + i++) = cpu_to_le64((u64)buffer);
++		*(prp_pool + i++) = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
+ 		buffer += page_size;
+ 		nprps--;
+ 	}
+-	*prp2 = (u64)dev->prp_pool;
++	*prp2 = nvme_virt_to_bus(dev, dev->prp_pool);
+ 
+ 	flush_dcache_range((ulong)dev->prp_pool, (ulong)dev->prp_pool +
+ 			   dev->prp_entry_num * sizeof(u64));
+@@ -356,6 +356,7 @@ static int nvme_configure_admin_queue(struct nvme_dev *dev)
+ 	int result;
+ 	u32 aqa;
+ 	u64 cap = dev->cap;
++	u64 dma_addr;
+ 	struct nvme_queue *nvmeq;
+ 	/* most architectures use 4KB as the page size */
+ 	unsigned page_shift = 12;
+@@ -396,8 +397,10 @@ static int nvme_configure_admin_queue(struct nvme_dev *dev)
+ 	dev->ctrl_config |= NVME_CC_IOSQES | NVME_CC_IOCQES;
+ 
+ 	writel(aqa, &dev->bar->aqa);
+-	nvme_writeq((ulong)nvmeq->sq_cmds, &dev->bar->asq);
+-	nvme_writeq((ulong)nvmeq->cqes, &dev->bar->acq);
++	dma_addr = nvme_virt_to_bus(dev, nvmeq->sq_cmds);
++	nvme_writeq(dma_addr, &dev->bar->asq);
++	dma_addr = nvme_virt_to_bus(dev, nvmeq->cqes);
++	nvme_writeq(dma_addr, &dev->bar->acq);
+ 
+ 	result = nvme_enable_ctrl(dev);
+ 	if (result)
+@@ -423,7 +426,7 @@ static int nvme_alloc_cq(struct nvme_dev *dev, u16 qid,
+ 
+ 	memset(&c, 0, sizeof(c));
+ 	c.create_cq.opcode = nvme_admin_create_cq;
+-	c.create_cq.prp1 = cpu_to_le64((ulong)nvmeq->cqes);
++	c.create_cq.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, nvmeq->cqes));
+ 	c.create_cq.cqid = cpu_to_le16(qid);
+ 	c.create_cq.qsize = cpu_to_le16(nvmeq->q_depth - 1);
+ 	c.create_cq.cq_flags = cpu_to_le16(flags);
+@@ -440,7 +443,7 @@ static int nvme_alloc_sq(struct nvme_dev *dev, u16 qid,
+ 
+ 	memset(&c, 0, sizeof(c));
+ 	c.create_sq.opcode = nvme_admin_create_sq;
+-	c.create_sq.prp1 = cpu_to_le64((ulong)nvmeq->sq_cmds);
++	c.create_sq.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, nvmeq->sq_cmds));
+ 	c.create_sq.sqid = cpu_to_le16(qid);
+ 	c.create_sq.qsize = cpu_to_le16(nvmeq->q_depth - 1);
+ 	c.create_sq.sq_flags = cpu_to_le16(flags);
+@@ -461,14 +464,14 @@ int nvme_identify(struct nvme_dev *dev, unsigned nsid,
+ 	memset(&c, 0, sizeof(c));
+ 	c.identify.opcode = nvme_admin_identify;
+ 	c.identify.nsid = cpu_to_le32(nsid);
+-	c.identify.prp1 = cpu_to_le64((u64)buffer);
++	c.identify.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
+ 
+ 	length -= (page_size - offset);
+ 	if (length <= 0) {
+ 		c.identify.prp2 = 0;
+ 	} else {
+ 		buffer += (page_size - offset);
+-		c.identify.prp2 = cpu_to_le64((u64)buffer);
++		c.identify.prp2 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
+ 	}
+ 
+ 	c.identify.cns = cpu_to_le32(cns);
+@@ -493,7 +496,7 @@ int nvme_get_features(struct nvme_dev *dev, unsigned fid, unsigned nsid,
+ 	memset(&c, 0, sizeof(c));
+ 	c.features.opcode = nvme_admin_get_features;
+ 	c.features.nsid = cpu_to_le32(nsid);
+-	c.features.prp1 = cpu_to_le64((u64)buffer);
++	c.features.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
+ 	c.features.fid = cpu_to_le32(fid);
+ 
+ 	ret = nvme_submit_admin_cmd(dev, &c, result);
+@@ -519,7 +522,7 @@ int nvme_set_features(struct nvme_dev *dev, unsigned fid, unsigned dword11,
+ 
+ 	memset(&c, 0, sizeof(c));
+ 	c.features.opcode = nvme_admin_set_features;
+-	c.features.prp1 = cpu_to_le64((u64)buffer);
++	c.features.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, buffer));
+ 	c.features.fid = cpu_to_le32(fid);
+ 	c.features.dword11 = cpu_to_le32(dword11);
+ 
+@@ -776,7 +779,7 @@ static ulong nvme_blk_rw(struct udevice *udev, lbaint_t blknr,
+ 		c.rw.slba = cpu_to_le64(slba);
+ 		slba += lbas;
+ 		c.rw.length = cpu_to_le16(lbas - 1);
+-		c.rw.prp1 = cpu_to_le64(temp_buffer);
++		c.rw.prp1 = cpu_to_le64(nvme_virt_to_bus(dev, temp_buffer));
+ 		c.rw.prp2 = cpu_to_le64(prp2);
+ 		status = nvme_submit_sync_cmd(dev->queues[NVME_IO_Q],
+ 				&c, NULL, IO_TIMEOUT);
+@@ -835,6 +838,7 @@ static int nvme_probe(struct udevice *udev)
+ 	struct nvme_id_ns *id;
+ 
+ 	ndev->instance = trailing_strtol(udev->name);
++	ndev->dev = udev->parent;
+ 
+ 	INIT_LIST_HEAD(&ndev->namespaces);
+ 	ndev->bar = dm_pci_map_bar(udev, PCI_BASE_ADDRESS_0,
+diff --git a/drivers/nvme/nvme.h b/drivers/nvme/nvme.h
+index c6aae4da5d..31e6899bca 100644
+--- a/drivers/nvme/nvme.h
++++ b/drivers/nvme/nvme.h
+@@ -7,8 +7,15 @@
+ #ifndef __DRIVER_NVME_H__
+ #define __DRIVER_NVME_H__
+ 
++#include <phys2bus.h>
+ #include <asm/io.h>
+ 
++#if CONFIG_IS_ENABLED(DM_USB)
++#define nvme_to_dev(_dev)     _dev->dev
++#else
++#define nvme_to_dev(_dev)     NULL
++#endif
++
+ struct nvme_id_power_state {
+ 	__le16			max_power;	/* centiwatts */
+ 	__u8			rsvd2;
+@@ -596,6 +603,9 @@ enum {
+ 
+ /* Represents an NVM Express device. Each nvme_dev is a PCI function. */
+ struct nvme_dev {
++#if CONFIG_IS_ENABLED(DM_USB)
++	struct udevice *dev;
++#endif
+ 	struct list_head node;
+ 	struct nvme_queue **queues;
+ 	u32 __iomem *dbs;
+@@ -635,4 +645,9 @@ struct nvme_ns {
+ 	u8 flbas;
+ };
+ 
++static inline dma_addr_t nvme_virt_to_bus(struct nvme_dev *dev, void *addr)
++{
++	return dev_phys_to_bus(nvme_to_dev(dev), virt_to_phys(addr));
++}
++
+ #endif /* __DRIVER_NVME_H__ */
+-- 
+2.35.3
+
