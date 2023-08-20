From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kernel: fix tpm_crb failed
Date: Sun, 20 Aug 2023 19:38:36 +0000
Message-ID: <250405.patch.2f150a0005c5@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405/commits/2f150a0005c58f3294a36826e6e1090881fed30a
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bugzilla: https://bugzilla.kernel.org/show_bug.cgi?id=217804
fix https://github.com/NixOS/nixpkgs/issues/250166
patch credit: Mario Limonciello <mario.limonciello@amd.com>
---
 pkgs/os-specific/linux/kernel/patches.nix          |  6 ++++++
 ...dont-make-vendor-check-required-for-probe.patch | 14 ++++++++++++++
 pkgs/top-level/linux-kernels.nix                   |  2 ++
 3 files changed, 22 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index f941ca9f007a..1d6ca1354889 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -57,4 +57,10 @@
     name = "export-rt-sched-migrate";
     patch = ./export-rt-sched-migrate.patch;
   };
+
+  #fix https://bugzilla.kernel.org/show_bug.cgi?id=217804
+  tpm-dont-make-vendor-check-required-for-probe = {
+    name = "tpm-dont-make-vendor-check-required-for-probe";
+    patch = ./tpm-dont-make-vendor-check-required-for-probe.patch;
+  };
 }
diff --git a/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch b/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
new file mode 100644
index 000000000000..a2a6a8249799
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/tpm-dont-make-vendor-check-required-for-probe.patch
@@ -0,0 +1,14 @@
+diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
+index 9eb1a18590123..b0e9931fe436c 100644
+--- a/drivers/char/tpm/tpm_crb.c
++++ b/drivers/char/tpm/tpm_crb.c
+@@ -472,8 +472,7 @@ static int crb_check_flags(struct tpm_chip *chip)
+ 	if (ret)
+ 		return ret;
+ 
+-	ret = tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL);
+-	if (ret)
++	if (tpm2_get_tpm_pt(chip, TPM2_PT_MANUFACTURER, &val, NULL))
+ 		goto release;
+ 
+ 	if (val == 0x414D4400U /* AMD */)
\ No newline at end of file
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index bf2114130e74..200f51b3eed6 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -164,6 +164,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.tpm-dont-make-vendor-check-required-for-probe
       ];
     };
 
@@ -179,6 +180,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.tpm-dont-make-vendor-check-required-for-probe
       ];
     };
 
