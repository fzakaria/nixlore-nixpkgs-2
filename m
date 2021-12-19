From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd-boot: Add kernelSigning{Key,Cert} options
Date: Sun, 19 Dec 2021 22:29:39 +0000
Message-ID: <151370.patch.175f3ab3f8d1@nixpkgs.nixlore.dev>
In-Reply-To: <151370@nixpkgs.nixlore.dev>
References: <151370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151370/commits/175f3ab3f8d11f0d24a3125ad6ced22954683cb5
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 33 ++++++++++++++--
 .../boot/loader/systemd-boot/systemd-boot.nix | 38 +++++++++++++++++++
 2 files changed, 68 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 1090099f1eb0..ee103b1110d6 100755
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -15,6 +15,7 @@ import re
 import datetime
 import glob
 import os.path
+import tempfile
 from typing import NamedTuple, List, Optional
 from packaging import version
 
@@ -24,9 +25,35 @@ class SystemIdentifier(NamedTuple):
     specialisation: Optional[str]
 
 
-def copy_if_not_exists(source: str, dest: str) -> None:
+def maybe_sign(source: str, is_kernel: bool) -> str:
+    # just return the clean image if we are not signing
+    # or if the image is not even a kernel image
+    if "@sbsigntool@" == "" or not is_kernel:
+        return source
+
+    signed_source = tempfile.mktemp()
+    subprocess.check_call(
+        [
+            "@sbsigntool@/bin/sbsign",
+            "--key",
+            "@kernelSigningKey@",
+            "--cert",
+            "@kernelSigningCert@",
+            "--output",
+            signed_source,
+            source
+        ],
+        stdout=subprocess.DEVNULL,
+        stderr=subprocess.DEVNULL
+    )
+
+    return signed_source
+
+
+def copy_if_not_exists(source: str, dest: str, is_kernel: bool) -> None:
     if not os.path.exists(dest):
-        shutil.copyfile(source, dest)
+        file_to_copy = maybe_sign(source, is_kernel)
+        shutil.copyfile(file_to_copy, dest)
 
 
 def generation_dir(profile: Optional[str], generation: int) -> str:
@@ -81,7 +108,7 @@ def copy_from_profile(profile: Optional[str], generation: int, specialisation: O
     store_dir = os.path.basename(os.path.dirname(store_file_path))
     efi_file_path = "@imageDir@/%s-%s.efi" % (store_dir, suffix)
     if not dry_run:
-        copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
+        copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path), name == "kernel")
     return efi_file_path
 
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 0b6418104e70..3e318869059b 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -26,6 +26,12 @@ let
 
     imageDir = if cfg.imageDir == "/" then "" else cfg.imageDir;
 
+    kernelSigningKey = optionalString (cfg.kernelSigningKey != null) cfg.kernelSigningKey;
+
+    kernelSigningCert = optionalString (cfg.kernelSigningCert != null) cfg.kernelSigningCert;
+
+    sbsigntool = optionalString (cfg.kernelSigningKey != null && cfg.kernelSigningCert != null) pkgs.sbsigntool;
+
     editor = if cfg.editor then "True" else "False";
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
@@ -128,6 +134,38 @@ in {
       '';
     };
 
+    kernelSigningKey = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = lib.mdDoc ''
+        The path to the PEM-encoded RSA private key to use for signing kernels,
+        so that they may be booted as EFI images in a UEFI Secure Boot environment.
+        This option is intended to be used when using a bootloader - other than
+        systemd-boot - that can EFISTUB-boot linux kernel images. In this case,
+        `boot.loader.systemd-boot.installBootloaderFiles` should be set to false.
+        This option doesn't make the module sign the systemd-boot bootloader files.
+
+        Kernel images will not be signed if either this option or
+        `boot.loader.systemd-boot.kernelSigningCert` are `null`.
+      '';
+    };
+
+    kernelSigningCert = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = lib.mdDoc ''
+        The path to the X.509 certificate to use for signing kernels,
+        so that they may be booted as EFI images in a UEFI Secure Boot environment.
+        This option is intended to be used when using a bootloader - other than
+        systemd-boot - that can EFISTUB-boot linux kernel images. In this case,
+        `boot.loader.systemd-boot.installBootloaderFiles` should be set to false.
+        This option doesn't make the module sign the systemd-boot bootloader files.
+
+        Kernel images will not be signed if either this option or
+        `boot.loader.systemd-boot.kernelSigningKey` are `null`.
+      '';
+    };
+
     editor = mkOption {
       default = true;
 
