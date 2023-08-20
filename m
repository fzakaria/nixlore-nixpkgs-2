From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kernel: fix tpm with patch v2
Date: Sun, 20 Aug 2023 19:38:37 +0000
Message-ID: <250405.patch.71160ee79e1d@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405/commits/71160ee79e1d233c89ebf086ff39bd4aa195ae7b
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from: https://lore.kernel.org/stable/20230821140230.1168-1-mario.limonciello@amd.com/
patch credit: Mario Limonciello <mario.limonciello@amd.com>
---
 ...make-vendor-check-required-for-probe.patch | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch b/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
index a2a6a8249799..5fb5ac72e942 100644
--- a/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
+++ b/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
@@ -1,14 +1,26 @@
 diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
-index 9eb1a18590123..b0e9931fe436c 100644
+index 9eb1a18590123..7faf670201ccc 100644
 --- a/drivers/char/tpm/tpm_crb.c
 +++ b/drivers/char/tpm/tpm_crb.c
-@@ -472,8 +472,7 @@ static int crb_check_flags(struct tpm_chip *chip)
+@@ -465,8 +465,12 @@ static bool crb_req_canceled(struct tpm_chip *chip, u8 status)
+ 
+ static int crb_check_flags(struct tpm_chip *chip)
+ {
++	int ret = 0;
++#ifdef CONFIG_X86
+ 	u32 val;
+-	int ret;
++
++	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD)
++		return ret;
+ 
+ 	ret = crb_request_locality(chip, 0);
  	if (ret)
- 		return ret;
+@@ -481,6 +485,7 @@ static int crb_check_flags(struct tpm_chip *chip)
  
--	ret = tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL);
--	if (ret)
-+	if (tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL))
- 		goto release;
+ release:
+ 	crb_relinquish_locality(chip, 0);
++#endif
  
- 	if (val == 0x414D4400U /* AMD */)
\ No newline at end of file
+ 	return ret;
+ }
\ No newline at end of file
