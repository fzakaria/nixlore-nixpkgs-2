From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd-boot: Make kernel/initrd install directory configurable
Date: Sun, 19 Dec 2021 22:29:38 +0000
Message-ID: <151370.patch.8eaafd4fdb64@nixpkgs.nixlore.dev>
In-Reply-To: <151370@nixpkgs.nixlore.dev>
References: <151370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151370/commits/8eaafd4fdb6442fcff92f58c6674fe17b8a822b1
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      |  6 ++---
 .../boot/loader/systemd-boot/systemd-boot.nix | 25 +++++++++++++++++++
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 7f8d96f3a51d..1090099f1eb0 100755
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -79,7 +79,7 @@ def copy_from_profile(profile: Optional[str], generation: int, specialisation: O
     store_file_path = profile_path(profile, generation, specialisation, name)
     suffix = os.path.basename(store_file_path)
     store_dir = os.path.basename(os.path.dirname(store_file_path))
-    efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
+    efi_file_path = "@imageDir@/%s-%s.efi" % (store_dir, suffix)
     if not dry_run:
         copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
     return efi_file_path
@@ -205,7 +205,7 @@ def remove_old_entries(gens: List[SystemIdentifier]) -> None:
             continue
         if not (prof, gen_number, None) in gens:
             os.unlink(path)
-    for path in glob.iglob("@efiSysMountPoint@/efi/nixos/*"):
+    for path in glob.iglob("@efiSysMountPoint@@imageDir@/????????????????????????????????-*.efi"):
         if not path in known_paths and not os.path.isdir(path):
             os.unlink(path)
 
@@ -290,7 +290,7 @@ def main() -> None:
                 print("updating systemd-boot from %s to %s" % (installed_version, available_version))
                 subprocess.check_call(["@systemd@/bin/bootctl", "--esp-path=@efiSysMountPoint@"] + bootctl_flags + ["update"])
 
-    mkdir_p("@efiSysMountPoint@/efi/nixos")
+    mkdir_p("@efiSysMountPoint@@imageDir@")
     mkdir_p("@efiSysMountPoint@/loader/entries")
 
     gens = get_generations()
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 1c8d76b9eff0..0b6418104e70 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -24,6 +24,8 @@ let
 
     installBootloaderFiles = if cfg.installBootloaderFiles then "True" else "False";
 
+    imageDir = if cfg.imageDir == "/" then "" else cfg.imageDir;
+
     editor = if cfg.editor then "True" else "False";
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
@@ -103,6 +105,29 @@ in {
       '';
     };
 
+    imageDir = mkOption {
+      default = "/EFI/nixos";
+
+      type = types.str;
+
+      apply = x: assert (hasPrefix "/" x || abort "Image directory path does not start with a forward slash as required"); x;
+
+      description = lib.mdDoc ''
+        The path on the boot partition where kernels and initrd files will
+        be copied to. You must specify a value for this option that starts
+        with a forward slash, because it will be prefixed by
+        `boot.loader.efi.efiSysMountPoint` during the copy operations. Note
+        that the systemd-boot module will remove all files in this path
+        that match the path name glob pattern
+        `????????????????????????????????-*.efi` (i.e. files whose name has
+        a dash as the 33rd character - NixOS prefixes kernels and initrd
+        images with base32 hashes - and ends in `.efi`), but that aren't
+        being kept based on option
+        `boot.loader.systemd-boot.configurationLimit`. Subdirectories and
+        files inside them are not affected.
+      '';
+    };
+
     editor = mkOption {
       default = true;
 
