From: "Arian van Putten" <arian@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: remove graceful option
Date: Thu, 01 Jun 2023 10:43:59 +0000
Message-ID: <235368.patch.3c010cd4efc2@nixpkgs.nixlore.dev>
In-Reply-To: <235368@nixpkgs.nixlore.dev>
References: <235368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235368/commits/3c010cd4efc2647b343dfad3e5e03d3e09ecc210
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never worked and the documentation for it was incorrect.
---
 .../systemd-boot/systemd-boot-builder.py      |  3 ---
 .../boot/loader/systemd-boot/systemd-boot.nix | 23 ++++++-------------
 2 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index a040518a5a57..a152040e5890 100755
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -247,9 +247,6 @@ def main() -> None:
     if "@canTouchEfiVariables@" != "1":
         bootctl_flags.append("--no-variables")
 
-    if "@graceful@" == "1":
-        bootctl_flags.append("--graceful")
-
     if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
         # bootctl uses fopen() with modes "wxe" and fails if the file exists.
         if os.path.exists("@efiSysMountPoint@/loader/loader.conf"):
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 8a3e89e5888b..fe1be170cfb7 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -26,7 +26,7 @@ let
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
-    inherit (cfg) consoleMode graceful;
+    inherit (cfg) consoleMode;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
 
@@ -71,6 +71,12 @@ in {
 
   imports =
     [ (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "enable" ] [ "boot" "loader" "systemd-boot" "enable" ])
+      (mkRemovedOptionModule [ "boot" "loader" "systemd-boot" "graceful" ] ''
+        The graceful option was added to handle failure of the `bootctl install` command.
+        However systemd doesn't support the --graceful flag for `bootctl install` and this
+        option was always silently ignored. If installing the boot loader is failing
+        try setting `boot.loader.efi.canTouchEfiVariables = false` instead.
+      '')
     ];
 
   options.boot.loader.systemd-boot = {
@@ -223,21 +229,6 @@ in {
       '';
     };
 
-    graceful = mkOption {
-      default = false;
-
-      type = types.bool;
-
-      description = lib.mdDoc ''
-        Invoke `bootctl install` with the `--graceful` option,
-        which ignores errors when EFI variables cannot be written or when the EFI System Partition
-        cannot be found. Currently only applies to random seed operations.
-
-        Only enable this option if `systemd-boot` otherwise fails to install, as the
-        scope or implication of the `--graceful` option may change in the future.
-      '';
-    };
-
   };
 
   config = mkIf cfg.enable {
