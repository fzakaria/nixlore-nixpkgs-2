From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sdboot-builder: group and make imports explicit
Date: Wed, 26 Jan 2022 02:25:01 +0000
Message-ID: <156798.patch.118a3e358c96@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798/commits/118a3e358c9605ecd3393e32a7a20ee8633a1b3e
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 69 ++++++++-----------
 1 file changed, 28 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index f54d96e7829f..4ae6db5d7689 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -1,20 +1,22 @@
 #! @python3@/bin/python3 -B
-import argparse
-import shutil
-import os
-import sys
-import errno
-import subprocess
+
+from argparse import ArgumentParser
+from datetime import datetime
+
 import glob
-import tempfile
-import errno
-import warnings
-import ctypes
-libc = ctypes.CDLL("libc.so.6")
 import re
-import datetime
-import glob
-import os.path
+
+import os
+from shutil import copyfile
+from ctypes import CDLL
+
+syncfs = CDLL("libc.so.6").syncfs
+
+import subprocess
+
+from sys import stderr
+from warnings import warn
+
 from typing import NamedTuple, Optional
 
 class SystemIdentifier(NamedTuple):
@@ -23,11 +25,6 @@ class SystemIdentifier(NamedTuple):
     specialisation: Optional[str]
 
 
-def copy_if_not_exists(source: str, dest: str) -> None:
-    if not os.path.exists(dest):
-        shutil.copyfile(source, dest)
-
-
 def generation_dir(gen: SystemIdentifier) -> str:
     if gen.profile:
         return f"/nix/var/nix/profiles/system-profiles/{gen.profile}-{gen.generation}-link"
@@ -79,8 +76,8 @@ def copy_from_profile(gen: SystemIdentifier, name: str, dry_run: bool = False) -
     suffix = os.path.basename(store_file_path)
     store_dir = os.path.basename(os.path.dirname(store_file_path))
     efi_file_path = f"/efi/nixos/{store_dir}-{suffix}.efi"
-    if not dry_run:
-        copy_if_not_exists(store_file_path, f"@efiSysMountPoint@{efi_file_path}")
+    if not dry_run and not os.path.exists(f"@efiSysMountPoint@{efi_file_path}"):
+        copyfile(store_file_path, f"@efiSysMountPoint@{efi_file_path}")
     return efi_file_path
 
 
@@ -96,7 +93,7 @@ def describe_generation(generation_dir: str) -> str:
     kernel_version = os.path.basename(module_dir)
 
     build_time = int(os.path.getctime(generation_dir))
-    build_date = datetime.datetime.fromtimestamp(build_time).strftime("%F")
+    build_date = datetime.fromtimestamp(build_time).strftime("%F")
 
     return f"NixOS {nixos_version}, Linux Kernel {kernel_version}, Built on {build_date}"
 
@@ -129,14 +126,6 @@ def write_entry(gen: SystemIdentifier, machine_id: str) -> None:
     os.rename(tmp_path, entry_file)
 
 
-def mkdir_p(path: str) -> None:
-    try:
-        os.makedirs(path)
-    except OSError as e:
-        if e.errno != errno.EEXIST or not os.path.isdir(path):
-            raise
-
-
 def get_generations(profile: Optional[str] = None) -> list[SystemIdentifier]:
     gen_list = subprocess.check_output([
         "@nix@/bin/nix-env",
@@ -193,16 +182,14 @@ def get_profiles() -> list[str]:
 
 
 def main() -> None:
-    parser = argparse.ArgumentParser(description="Update NixOS-related systemd-boot files")
+    parser = ArgumentParser(description="Update NixOS-related systemd-boot files")
     parser.add_argument("default_config", metavar="DEFAULT-CONFIG", help="The default NixOS config to boot")
     args = parser.parse_args()
 
     try:
         with open("/etc/machine-id") as machine_file:
             machine_id = machine_file.readlines()[0]
-    except IOError as e:
-        if e.errno != errno.ENOENT:
-            raise
+    except FileNotFoundError:
         # Since systemd version 232 a machine ID is required and it might not
         # be there on newly installed systems, so let's generate one so that
         # bootctl can find it and we can also pass it to write_entry() later.
@@ -212,7 +199,7 @@ def main() -> None:
         ).stdout.rstrip()
 
     if os.getenv("NIXOS_INSTALL_GRUB") == "1":
-        warnings.warn("NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER", DeprecationWarning)
+        warn("NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER", DeprecationWarning)
         os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
 
     if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
@@ -253,8 +240,8 @@ def main() -> None:
         if needs_install:
             subprocess.check_call(["@systemd@/bin/bootctl", "--path=@efiSysMountPoint@", "update"])
 
-    mkdir_p("@efiSysMountPoint@/efi/nixos")
-    mkdir_p("@efiSysMountPoint@/loader/entries")
+    os.makedirs("@efiSysMountPoint@/efi/nixos", exist_ok=True)
+    os.makedirs("@efiSysMountPoint@/loader/entries", exist_ok=True)
 
     gens = get_generations()
     for profile in get_profiles():
@@ -269,7 +256,7 @@ def main() -> None:
                 write_loader_conf(gen)
         except OSError as e:
             profile = f"profile '{gen.profile}'" if gen.profile else "default profile"
-            print(f"ignoring {profile} in the list of boot entries because of the following error:", e, sep="\n", file=sys.stderr)
+            print(f"ignoring {profile} in the list of boot entries because of the following error:", e, sep="\n", file=stderr)
 
     for root, _, files in os.walk("@efiSysMountPoint@/efi/nixos/.extra-files", topdown=False):
         relative_root = root.removeprefix("@efiSysMountPoint@/efi/nixos/.extra-files").removeprefix("/")
@@ -286,7 +273,7 @@ def main() -> None:
             os.rmdir(actual_root)
         os.rmdir(root)
 
-    mkdir_p("@efiSysMountPoint@/efi/nixos/.extra-files")
+    os.makedirs("@efiSysMountPoint@/efi/nixos/.extra-files", exist_ok=True)
 
     subprocess.check_call("@copyExtraFiles@")
 
@@ -294,9 +281,9 @@ def main() -> None:
     # it can leave the system in an unbootable state, when a crash/outage
     # happens shortly after an update. To decrease the likelihood of this
     # event sync the efi filesystem after each update.
-    rc = libc.syncfs(os.open("@efiSysMountPoint@", os.O_RDONLY))
+    rc = syncfs(os.open("@efiSysMountPoint@", os.O_RDONLY))
     if rc != 0:
-        print("could not sync @efiSysMountPoint@:", os.strerror(rc), file=sys.stderr)
+        print("could not sync @efiSysMountPoint@:", os.strerror(rc), file=stderr)
 
 
 if __name__ == "__main__":
