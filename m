From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/hardware/busylight: init at 0.26.0
Date: Tue, 25 Jul 2023 16:18:28 +0000
Message-ID: <245412.patch.010374320d4c@nixpkgs.nixlore.dev>
In-Reply-To: <245412@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412/commits/010374320d4c55df635d83af6ec2ed5b448f659f
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 ++
 nixos/modules/hardware/busylight.nix          | 23 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/hardware/busylight.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d8faa5e11dbe..bf4558394c4f 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -141,6 +141,8 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
 
+- USB driven LED lights are now supported using `hardware.busylight.enable = true` and `python3Packages.busylight`.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The `qemu-vm.nix` module by default now identifies block devices via
diff --git a/nixos/modules/hardware/busylight.nix b/nixos/modules/hardware/busylight.nix
new file mode 100644
index 000000000000..90699af338ee
--- /dev/null
+++ b/nixos/modules/hardware/busylight.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+let cfg = config.hardware.busylight;
+
+in
+
+{
+  options.hardware.busylight = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Enables udev rules for busylight-compatible devices.  By
+        default grants access to all users.  You may want to install
+        the busylight package.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ pkgs.python3Packages.busylight ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d7a786424cd5..5c370ba2be8d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./hardware/all-firmware.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
+  ./hardware/busylight.nix
   ./hardware/ckb-next.nix
   ./hardware/corectrl.nix
   ./hardware/cpu/amd-microcode.nix
