From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos: systemd: initrd: add luks support
Date: Mon, 04 Apr 2022 20:33:54 +0000
Message-ID: <167231.patch.d97a8c47e764@nixpkgs.nixlore.dev>
In-Reply-To: <167231@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231/commits/d97a8c47e76409b99d60093e777cabac6626bef5
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../system/boot/initrd-systemd-luks.nix       | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 nixos/modules/system/boot/initrd-systemd-luks.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f1c3ddccae19..4a56b7f86379 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1184,6 +1184,7 @@
   ./system/boot/timesyncd.nix
   ./system/boot/tmp.nix
   ./system/boot/initrd-systemd-udev.nix
+  ./system/boot/initrd-systemd-luks.nix
   ./system/etc/etc-activation.nix
   ./tasks/auto-upgrade.nix
   ./tasks/bcache.nix
diff --git a/nixos/modules/system/boot/initrd-systemd-luks.nix b/nixos/modules/system/boot/initrd-systemd-luks.nix
new file mode 100644
index 000000000000..8cb9af3373e1
--- /dev/null
+++ b/nixos/modules/system/boot/initrd-systemd-luks.nix
@@ -0,0 +1,50 @@
+{ lib, pkgs, config, ... }:
+with lib;
+let
+  systemd = config.boot.initrd.systemd.package;
+  crypttab =
+    let
+      luksDevices = attrValues config.boot.initrd.luks.devices;
+      stringifyLuksDevice = { name, device, header, keyFile, keyFileSize, keyFileOffset, allowDiscards, ... }@fs:
+        let
+          opts =
+            optional allowDiscards "discard" ++
+            optional (keyFileOffset != null) "keyfile-offset=${keyFileOffset}" ++
+            optional (keyFileSize != null) "keyfile-size=${keyFileSize}" ++
+            optional (header != null) "header=${header}";
+          optsSection = lib.concatStringsSep "," opts;
+          keyFileSection = if keyFile == null then "-" else keyFile;
+        in
+        "${name} ${device} ${keyFileSection} ${optsSection}";
+    in
+    lib.concatMapStringsSep "\n" stringifyLuksDevice luksDevices;
+in
+{
+  config = {
+    boot.initrd.availableKernelModules =
+      [ "dm_mod" "dm_crypt" "cryptd" "input_leds" ]
+      ++ config.boot.initrd.luks.cryptoModules ++ [
+        "ecb"
+      ];
+
+    boot.initrd.systemd = {
+      additionalUpstreamUnits = [
+        "cryptsetup-pre.target"
+        "cryptsetup.target"
+        "remote-cryptsetup.target"
+      ];
+
+      initrdBin = [
+        pkgs.cryptsetup
+      ];
+
+      contents = {
+        "/etc/crypttab".text = crypttab;
+      };
+
+      storePaths = [
+        "${systemd}/lib/systemd/systemd-cryptsetup"
+      ];
+    };
+  };
+}
