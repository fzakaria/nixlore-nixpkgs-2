From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos/system/boot/loader: boot.loader.timeout -> boot.loader.defaults.timeout
Date: Sat, 22 Jul 2023 20:41:20 +0000
Message-ID: <244907.patch.c334748b1378@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/c334748b13785042c37842de85a6e07181d51827
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use here a fake stub module called `defaults` which is always disabled to store
data-only global settings.
---
 nixos/modules/module-list.nix                 |  2 ++
 nixos/modules/system/boot/loader/defaults.nix | 36 +++++++++++++++++++
 nixos/modules/system/boot/loader/loader.nix   | 11 +-----
 3 files changed, 39 insertions(+), 10 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/defaults.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c7d68134b946..ee77de8b0124 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1466,6 +1466,8 @@
   ./system/boot/kernel.nix
   ./system/boot/kexec.nix
   ./system/boot/loader/bootloaders.nix
+  ./system/boot/loader/defaults.nix
+  ./system/boot/loader/direct-boot.nix
   ./system/boot/loader/efi.nix
   ./system/boot/loader/generations-dir/generations-dir.nix
   ./system/boot/loader/generic-extlinux-compatible
diff --git a/nixos/modules/system/boot/loader/defaults.nix b/nixos/modules/system/boot/loader/defaults.nix
new file mode 100644
index 000000000000..48f827d69f8d
--- /dev/null
+++ b/nixos/modules/system/boot/loader/defaults.nix
@@ -0,0 +1,36 @@
+{ config, lib, utils, ... }:
+
+with lib;
+
+{
+  meta = {
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+
+  options.boot.loader.defaults = utils.mkBootLoaderOption {
+    enable = mkOption {
+      default = false;
+      readOnly = true;
+      type = types.bool;
+      internal = true;
+    };
+
+    timeout = mkOption {
+      default = 5;
+      type = types.nullOr types.int;
+      description = lib.mdDoc ''
+        Timeout (in seconds) until bootloader starts the default menu item.
+        Use `null` to require the user to select an entry.
+
+        Not all bootloaders supports timeouts.
+      '';
+    };
+  };
+
+  config = {
+    boot.loader.defaults = {
+      id = "fake-bootloader-for-defaults";
+      installHook = "";
+    };
+  };
+}
diff --git a/nixos/modules/system/boot/loader/loader.nix b/nixos/modules/system/boot/loader/loader.nix
index 0e33264271bf..cbdff88db426 100644
--- a/nixos/modules/system/boot/loader/loader.nix
+++ b/nixos/modules/system/boot/loader/loader.nix
@@ -6,15 +6,6 @@ with lib;
   imports = [
     (mkRenamedOptionModule [ "boot" "loader" "grub" "timeout" ] [ "boot" "loader" "timeout" ])
     (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "timeout" ] [ "boot" "loader" "timeout" ])
+    (mkRenamedOptionModule [ "boot" "loader" "timeout" ] [ "boot" "loader" "defaults" "timeout" ])
   ];
-
-    options = {
-        boot.loader.timeout =  mkOption {
-            default = 5;
-            type = types.nullOr types.int;
-            description = lib.mdDoc ''
-              Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
-            '';
-        };
-    };
 }
