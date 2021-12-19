From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd-boot: Add installBootloaderFiles option
Date: Sun, 19 Dec 2021 22:29:37 +0000
Message-ID: <151370.patch.11fb243b89e0@nixpkgs.nixlore.dev>
In-Reply-To: <151370@nixpkgs.nixlore.dev>
References: <151370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151370/commits/11fb243b89e01a0622c70fb5d9f8682cf2bdaa17
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      |  8 +++++--
 .../boot/loader/systemd-boot/systemd-boot.nix | 21 +++++++++++++++++++
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index a040518a5a57..7f8d96f3a51d 100755
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -250,7 +250,11 @@ def main() -> None:
     if "@graceful@" == "1":
         bootctl_flags.append("--graceful")
 
-    if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
+    if not @installBootloaderFiles@:
+        # There is nothing to do here if we don't actually want to install or
+        # update the systemd-boot bootloader files on the boot partition.
+        pass
+    elif os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
         # bootctl uses fopen() with modes "wxe" and fails if the file exists.
         if os.path.exists("@efiSysMountPoint@/loader/loader.conf"):
             os.unlink("@efiSysMountPoint@/loader/loader.conf")
@@ -299,7 +303,7 @@ def main() -> None:
             write_entry(*gen, machine_id, current=is_default)
             for specialisation in get_specialisations(*gen):
                 write_entry(*specialisation, machine_id, current=is_default)
-            if is_default:
+            if @installBootloaderFiles@ and is_default:
                 write_loader_conf(*gen)
         except OSError as e:
             # See https://github.com/NixOS/nixpkgs/issues/114552
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 8a3e89e5888b..1c8d76b9eff0 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -22,6 +22,8 @@ let
 
     timeout = optionalString (config.boot.loader.timeout != null) config.boot.loader.timeout;
 
+    installBootloaderFiles = if cfg.installBootloaderFiles then "True" else "False";
+
     editor = if cfg.editor then "True" else "False";
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
@@ -82,6 +84,25 @@ in {
       description = lib.mdDoc "Whether to enable the systemd-boot (formerly gummiboot) EFI boot manager";
     };
 
+    installBootloaderFiles = mkOption {
+      default = true;
+
+      type = types.bool;
+
+      description = lib.mdDoc ''
+        Whether to actually install the systemd-boot bootloader files.
+        Setting this to false makes it so the module only copies the
+        kernels to the boot partition and generates boot loader specification
+        entries for them. This is useful for when you want to use a
+        bootloader - not managed by NixOS - that is able to boot using such
+        boot loader specification entries.
+
+        The `memtest86` option is unaffected by this option: if that option
+        is set to `true`, the MemTest86 image will be copied and a boot loader
+        specification entry will be created for it, even if this is set to false.
+      '';
+    };
+
     editor = mkOption {
       default = true;
 
