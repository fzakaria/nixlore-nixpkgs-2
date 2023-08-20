From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Backport https://github.com/torvalds/linux/commit/8f7f35e5aa6f2182eabcfa3abef4d898a48e9aa8
Date: Sun, 20 Aug 2023 19:38:42 +0000
Message-ID: <250405.patch.d3ac83cc4d6e@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405/commits/d3ac83cc4d6e3c827bf5764ad80f01ccad95ebde
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix     | 10 ++-
 .../os-specific/linux/kernel/tpm-crb-v4.patch | 75 -------------------
 pkgs/top-level/linux-kernels.nix              | 12 ++-
 3 files changed, 16 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/tpm-crb-v4.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 53fa9b89d096..a0858b01fd33 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -59,8 +59,12 @@
   };
 
   #fix https://bugzilla.kernel.org/show_bug.cgi?id=217804
-  tpm-crb-v4 = {
-    name = "tpm-crb-v4";
-    patch = ./tpm-crb-v4.patch;
+  tpm-crb = rec {
+    name = "tpm-crb";
+    patch = fetchpatch {
+      name = name + ".patch";
+      url = "https://github.com/torvalds/linux/commit/8f7f35e5aa6f2182eabcfa3abef4d898a48e9aa8.patch";
+      sha256 = "sha256-j+wtITmYwqm1Oa6BUGO1t2sg/glAZPLvdZLV6PwdKAQ=";
+    };
   };
 }
diff --git a/pkgs/os-specific/linux/kernel/tpm-crb-v4.patch b/pkgs/os-specific/linux/kernel/tpm-crb-v4.patch
deleted file mode 100644
index 84c45a952689..000000000000
--- a/pkgs/os-specific/linux/kernel/tpm-crb-v4.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-Cc: stable@vger.kernel.org
-Fixes: 554b841d4703 ("tpm: Disable RNG for all AMD fTPMs")
-Reported-by: Todd Brandt <todd.e.brandt@intel.com>
-Closes: https://bugzilla.kernel.org/show_bug.cgi?id=217804
-Reported-by: Patrick Steinhardt <ps@pks.im>
-Reported-by: Raymond Jay Golo <rjgolo@gmail.com>
-Reported-by: Ronan Pigott <ronan@rjp.ie>
-Reviewed-by: Jerry Snitselaar <jsnitsel@redhat.com>
-Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
----
-v4:
-* Report the victim: Lenovo Legion Y540
-* Add reported-by's back due popular request.
-v3:
-* Forgot to amend config flags.
-v2:
-* CONFIG_X86
-* Removed "Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>"
-* Removed "Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>"
----
- drivers/char/tpm/tpm_crb.c | 33 ++++++++-------------------------
- 1 file changed, 8 insertions(+), 25 deletions(-)
-
-diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
-index 65ff4d2fbe8d..ea085b14ab7c 100644
---- a/drivers/char/tpm/tpm_crb.c
-+++ b/drivers/char/tpm/tpm_crb.c
-@@ -463,28 +463,6 @@ static bool crb_req_canceled(struct tpm_chip *chip, u8 status)
- 	return (cancel & CRB_CANCEL_INVOKE) == CRB_CANCEL_INVOKE;
- }
- 
--static int crb_check_flags(struct tpm_chip *chip)
--{
--	u32 val;
--	int ret;
--
--	ret = crb_request_locality(chip, 0);
--	if (ret)
--		return ret;
--
--	ret = tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL);
--	if (ret)
--		goto release;
--
--	if (val == 0x414D4400U /* AMD */)
--		chip->flags |= TPM_CHIP_FLAG_HWRNG_DISABLED;
--
--release:
--	crb_relinquish_locality(chip, 0);
--
--	return ret;
--}
--
- static const struct tpm_class_ops tpm_crb = {
- 	.flags = TPM_OPS_AUTO_STARTUP,
- 	.status = crb_status,
-@@ -827,9 +805,14 @@ static int crb_acpi_add(struct acpi_device *device)
- 	if (rc)
- 		goto out;
- 
--	rc = crb_check_flags(chip);
--	if (rc)
--		goto out;
-+#ifdef CONFIG_X86
-+	/* A quirk for https://www.amd.com/en/support/kb/faq/pa-410 */
-+	if (boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
-+	    priv->sm != ACPI_TPM2_COMMAND_BUFFER_WITH_PLUTON) {
-+		dev_info(dev, "Disabling hwrng\n");
-+		chip->flags |= TPM_CHIP_FLAG_HWRNG_DISABLED;
-+	}
-+#endif /* CONFIG_X86 */
- 
- 	rc = tpm_chip_register(chip);
- 
--- 
\ No newline at end of file
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 05d409d8cf53..3c07a452764a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -164,7 +164,9 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.tpm-crb-v4
+
+        # From 6.1.46, remove wit when upstream included
+        kernelPatches.tpm-crb
       ];
     };
 
@@ -180,7 +182,9 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.tpm-crb-v4
+
+        # From 6.4.11, remove wit when upstream 
+        kernelPatches.tpm-crb
       ];
     };
 
@@ -188,7 +192,9 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.tpm-crb-v4
+
+        # From 6.5.0, remove wit when upstream included
+        kernelPatches.tpm-crb
       ];
     };
 
