From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update patch v3
Date: Sun, 20 Aug 2023 19:38:39 +0000
Message-ID: <250405.patch.9619dd4039e8@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405/commits/9619dd4039e89ea29bbf9afc361dd32aecb1a0d3
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from: https://lore.kernel.org/lkml/20230822231510.2263255-1-jarkko@kernel.org/
---
 pkgs/os-specific/linux/kernel/patches.nix     |  6 +-
 .../os-specific/linux/kernel/tpm-crb-v3.patch | 67 +++++++++++++++++++
 ...make-vendor-check-required-for-probe.patch | 26 -------
 pkgs/top-level/linux-kernels.nix              |  4 +-
 4 files changed, 72 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/tpm-crb-v3.patch
 delete mode 100644 pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 1d6ca1354889..10dbbb1de262 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -59,8 +59,8 @@
   };
 
   #fix https://bugzilla.kernel.org/show_bug.cgi?id=217804
-  tpm-dont-make-vendor-check-required-for-probe = {
-    name = "tpm-dont-make-vendor-check-required-for-probe";
-    patch = ./tpm-dont-make-vendor-check-required-for-probe.patch;
+  tpm-crb-v3 = {
+    name = "tpm-crb-v3";
+    patch = ./tpm-crb-v3.patch;
   };
 }
diff --git a/pkgs/os-specific/linux/kernel/tpm-crb-v3.patch b/pkgs/os-specific/linux/kernel/tpm-crb-v3.patch
new file mode 100644
index 000000000000..7bd11b0be8da
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/tpm-crb-v3.patch
@@ -0,0 +1,67 @@
+Cc: stable@vger.kernel.org
+Fixes: 554b841d4703 ("tpm: Disable RNG for all AMD fTPMs")
+Reported-by: Todd Brandt <todd.e.brandt@intel.com>
+Closes: https://bugzilla.kernel.org/show_bug.cgi?id=217804
+Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
+---
+v3:
+* Forgot to amend config flags.
+v2:
+* CONFIG_X86
+* Removed "Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>"
+* Removed "Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>"
+---
+ drivers/char/tpm/tpm_crb.c | 33 ++++++++-------------------------
+ 1 file changed, 8 insertions(+), 25 deletions(-)
+
+diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
+index 65ff4d2fbe8d..ea085b14ab7c 100644
+--- a/drivers/char/tpm/tpm_crb.c
++++ b/drivers/char/tpm/tpm_crb.c
+@@ -463,28 +463,6 @@ static bool crb_req_canceled(struct tpm_chip *chip, u8 status)
+ 	return (cancel & CRB_CANCEL_INVOKE) == CRB_CANCEL_INVOKE;
+ }
+ 
+-static int crb_check_flags(struct tpm_chip *chip)
+-{
+-	u32 val;
+-	int ret;
+-
+-	ret = crb_request_locality(chip, 0);
+-	if (ret)
+-		return ret;
+-
+-	ret = tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL);
+-	if (ret)
+-		goto release;
+-
+-	if (val == 0x414D4400U /* AMD */)
+-		chip->flags |= TPM_CHIP_FLAG_HWRNG_DISABLED;
+-
+-release:
+-	crb_relinquish_locality(chip, 0);
+-
+-	return ret;
+-}
+-
+ static const struct tpm_class_ops tpm_crb = {
+ 	.flags = TPM_OPS_AUTO_STARTUP,
+ 	.status = crb_status,
+@@ -827,9 +805,14 @@ static int crb_acpi_add(struct acpi_device *device)
+ 	if (rc)
+ 		goto out;
+ 
+-	rc = crb_check_flags(chip);
+-	if (rc)
+-		goto out;
++#ifdef CONFIG_X86
++	/* A quirk for https://www.amd.com/en/support/kb/faq/pa-410 */
++	if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
++	    priv->sm != ACPI_TPM2_COMMAND_BUFFER_WITH_PLUTON) {
++		dev_info(dev, "Disabling hwrng\n");
++		chip->flags |= TPM_CHIP_FLAG_HWRNG_DISABLED;
++	}
++#endif /* CONFIG_X86 */
+ 
+ 	rc = tpm_chip_register(chip);
+ 
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch b/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
deleted file mode 100644
index 5fb5ac72e942..000000000000
--- a/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
-index 9eb1a18590123..7faf670201ccc 100644
---- a/drivers/char/tpm/tpm_crb.c
-+++ b/drivers/char/tpm/tpm_crb.c
-@@ -465,8 +465,12 @@ static bool crb_req_canceled(struct tpm_chip *chip, u8 status)
- 
- static int crb_check_flags(struct tpm_chip *chip)
- {
-+	int ret = 0;
-+#ifdef CONFIG_X86
- 	u32 val;
--	int ret;
-+
-+	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD)
-+		return ret;
- 
- 	ret = crb_request_locality(chip, 0);
- 	if (ret)
-@@ -481,6 +485,7 @@ static int crb_check_flags(struct tpm_chip *chip)
- 
- release:
- 	crb_relinquish_locality(chip, 0);
-+#endif
- 
- 	return ret;
- }
\ No newline at end of file
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index c002398b381f..a1175e0bc855 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -164,7 +164,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.tpm-dont-make-vendor-check-required-for-probe
+        kernelPatches.tpm-crb-v3
       ];
     };
 
@@ -180,7 +180,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.tpm-dont-make-vendor-check-required-for-probe
+        kernelPatches.tpm-crb-v3
       ];
     };
 
