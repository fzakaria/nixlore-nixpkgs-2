From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] a
Date: Tue, 28 Feb 2023 11:07:24 +0000
Message-ID: <218789.patch.0faeae00c596@nixpkgs.nixlore.dev>
In-Reply-To: <218789@nixpkgs.nixlore.dev>
References: <218789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218789/commits/0faeae00c5965ec65758a664efe6d22472fa3030
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ies-from-firmware-dtb-to-the-loaded-.patch | 80 +++++++++----------
 1 file changed, 40 insertions(+), 40 deletions(-)

diff --git a/pkgs/misc/uboot/0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch b/pkgs/misc/uboot/0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
index 8c4c3eff5492..f6d8681d88a7 100644
--- a/pkgs/misc/uboot/0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
+++ b/pkgs/misc/uboot/0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
@@ -25,68 +25,68 @@ Origin: https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1
  1 file changed, 48 insertions(+)
 
 diff --git a/board/raspberrypi/rpi/rpi.c b/board/raspberrypi/rpi/rpi.c
-index 372b26b6f2..64b8684b68 100644
+index 8603c93de7..71fd025b09 100644
 --- a/board/raspberrypi/rpi/rpi.c
 +++ b/board/raspberrypi/rpi/rpi.c
-@@ -495,10 +495,58 @@ void *board_fdt_blob_setup(void)
- 	return (void *)fw_dtb_pointer;
- }
+@@ -502,11 +502,56 @@ void *board_fdt_blob_setup(int *err)
  
+        return (void *)fw_dtb_pointer;
+ }
 +int copy_property(void *dst, void *src, char *path, char *property)
 +{
-+	int dst_offset, src_offset;
-+	const fdt32_t *prop;
-+	int len;
++       int dst_offset, src_offset;
++       const fdt32_t *prop;
++       int len;
 +
-+	src_offset = fdt_path_offset(src, path);
-+	dst_offset = fdt_path_offset(dst, path);
++       src_offset = fdt_path_offset(src, path);
++       dst_offset = fdt_path_offset(dst, path);
 +
-+	if (src_offset < 0 || dst_offset < 0)
-+		return -1;
++       if (src_offset < 0 || dst_offset < 0)
++               return -1;
 +
-+	prop = fdt_getprop(src, src_offset, property, &len);
-+	if (!prop)
-+		return -1;
++       prop = fdt_getprop(src, src_offset, property, &len);
++       if (!prop)
++               return -1;
 +
-+	return fdt_setprop(dst, dst_offset, property, prop, len);
++       return fdt_setprop(dst, dst_offset, property, prop, len);
 +}
 +
 +/* Copy tweaks from the firmware dtb to the loaded dtb */
 +void  update_fdt_from_fw(void *fdt, void *fw_fdt)
 +{
-+	/* Using dtb from firmware directly; leave it alone */
-+	if (fdt == fw_fdt)
-+		return;
++       /* Using dtb from firmware directly; leave it alone */
++       if (fdt == fw_fdt)
++               return;
 +
-+	/* The firmware provides a more precie model; so copy that */
-+	copy_property(fdt, fw_fdt, "/", "model");
++       /* The firmware provides a more precie model; so copy that */
++       copy_property(fdt, fw_fdt, "/", "model");
 +
-+	/* memory reserve as suggested by the firmware */
-+	copy_property(fdt, fw_fdt, "/", "memreserve");
++       /* memory reserve as suggested by the firmware */
++       copy_property(fdt, fw_fdt, "/", "memreserve");
 +
-+	/* Adjust dma-ranges for the SD card and PCI bus as they can depend on
-+	 * the SoC revision
-+	 */
-+	copy_property(fdt, fw_fdt, "emmc2bus", "dma-ranges");
-+	copy_property(fdt, fw_fdt, "pcie0", "dma-ranges");
++       /* Adjust dma-ranges for the SD card and PCI bus as they can depend on
++        * the SoC revision
++        */
++       copy_property(fdt, fw_fdt, "emmc2bus", "dma-ranges");
++       copy_property(fdt, fw_fdt, "pcie0", "dma-ranges");
 +
-+	/* Bootloader configuration template exposes as nvmem */
-+	if (copy_property(fdt, fw_fdt, "blconfig", "reg") == 0)
-+		copy_property(fdt, fw_fdt, "blconfig", "status");
++       /* Bootloader configuration template exposes as nvmem */
++       if (copy_property(fdt, fw_fdt, "blconfig", "reg") == 0)
++               copy_property(fdt, fw_fdt, "blconfig", "status");
 +
-+	/* kernel address randomisation seed as provided by the firmware */
-+	copy_property(fdt, fw_fdt, "/chosen", "kaslr-seed");
++       /* kernel address randomisation seed as provided by the firmware */
++       copy_property(fdt, fw_fdt, "/chosen", "kaslr-seed");
 +}
-+
+ 
  int ft_board_setup(void *blob, struct bd_info *bd)
  {
- 	int node;
- 
-+	update_fdt_from_fw(blob, (void *)fw_dtb_pointer);
-+
- 	node = fdt_node_offset_by_compatible(blob, -1, "simple-framebuffer");
- 	if (node < 0)
- 		lcd_dt_simplefb_add_node(blob);
+        int node;
+-
++    update_fdt_from_fw(blob, (void *)fw_dtb_pointer);
+        node = fdt_node_offset_by_compatible(blob, -1, "simple-framebuffer");
+        if (node < 0)
+                fdt_simplefb_add_node(blob);
+
 -- 
 2.32.0
 
