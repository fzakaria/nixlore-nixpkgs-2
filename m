From: "Thomas Hobson" <thomas@hexf.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: add keyScript option
Date: Sun, 27 Aug 2023 05:17:08 +0000
Message-ID: <251715.patch.f090e93ee8be@nixpkgs.nixlore.dev>
In-Reply-To: <251715@nixpkgs.nixlore.dev>
References: <251715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251715/commits/f090e93ee8be08cdbed8ab73bf38a5246f664d65
X-GitHub-Login: HexF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, dataset credentials were only able to be provided through a file on disk or a prompted password.
This is problematic for systems which want to make use of tools such as [clevis](https://github.com/latchset/clevis) to bind datasets to TPMs.
Clevis is included in this PR as a reference example.
These changes introduce the concepet of key scripts, which are run before attempting an interactive password prompt and are able to unlock the dataset.
---
 .../manual/release-notes/rl-2311.section.md   |  5 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/system/boot/clevis.nix          | 56 +++++++++++++++
 nixos/modules/tasks/filesystems/zfs.nix       | 72 +++++++++++++++----
 4 files changed, 120 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/system/boot/clevis.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index e9597e6b72240..6fd7b478bf7a1 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -6,6 +6,8 @@
 
 - Support for WiFi6 (IEEE 802.11ax) and WPA3-SAE-PK was enabled in the `hostapd` package, along with a significant rework of the hostapd module.
 
+- ZFS now supports loading keys automatically at boot with the `boot.zfs.keyScripts` option.
+
 ## New Services {#sec-release-23.11-new-services}
 
 - [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone. Available as [services.mchprs](#opt-services.mchprs.enable).
@@ -50,6 +52,9 @@
 
 - [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system. Available as [services.eris-server](#opt-services.eris-server.enable).
 
+- [clevis](https://github.com/latchset/clevis). Clevis is an automatic encryption framework, notable for it's full disk encryption capabilities. Available as [boot.initrd.clevis](#opt-boot.initrd.clevis.enable).
+
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - The `boot.loader.raspberryPi` options have been marked deprecated, with intent for removal for NixOS 24.11. They had a limited use-case, and do not work like people expect. They required either very old installs ([before mid-2019](https://github.com/NixOS/nixpkgs/pull/62462)) or customized builds out of scope of the standard and generic AArch64 support. That option set never supported the Raspberry Pi 4 family of devices.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3812aa14760dd..dd9908028b5c7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1369,6 +1369,7 @@
   ./system/activation/bootspec.nix
   ./system/activation/top-level.nix
   ./system/boot/binfmt.nix
+  ./system/boot/clevis.nix
   ./system/boot/emergency-mode.nix
   ./system/boot/grow-partition.nix
   ./system/boot/initrd-network.nix
diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
new file mode 100644
index 0000000000000..17dfe3a6e66ee
--- /dev/null
+++ b/nixos/modules/system/boot/clevis.nix
@@ -0,0 +1,56 @@
+{config, lib, pkgs, ...}:
+
+with lib;
+
+let
+  cfg = config.boot.initrd.clevis;
+  zfsKeyScript = ''
+  filesystem=$1
+
+  # check for zfs property latchset.clevis:decrypt = "yes"
+  zfs get -rH latchset.clevis:decrypt $filesystem | awk '{exit $3 != "yes"}' || { echo "Clevis decryption not enabled";  exit 1; }
+
+  # then load jwe from latchset.clevis:jwe, decrypt and pass to zfs load-keys
+  zfs get -rH latchset.clevis:jwe $filesystem | awk '{print $3}' | clevis decrypt | zfs load-key $filesystem
+  '';
+in
+{
+  imports = [];
+
+  options = {
+    boot.initrd.clevis.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = lib.mdDoc ''
+        Enable automatic unlocking of ZFS datasets using native encryption,
+        with a password secured by clevis.
+      '';
+    };
+
+    boot.initrd.clevis.package = mkOption {
+      type = types.package;
+      defaultText = "pkgs.clevis";
+      description = lib.mdDoc ''
+        Clevis package.
+      '';
+    };
+  };
+
+  config = mkIf (cfg.enable) {
+    # TODO: assert systemd initrd
+    boot.initrd.clevis.package = mkDefault pkgs.clevis;
+
+    # Include clevis package in initrd
+    boot.initrd.systemd.storePaths = [
+      cfg.package
+      "${pkgs.jose}/bin/jose"
+      "${pkgs.tpm2-tools}/bin/tpm2_createprimary"
+      "${pkgs.tpm2-tools}/bin/tpm2_flushcontext"
+      "${pkgs.tpm2-tools}/bin/tpm2_load"
+      "${pkgs.tpm2-tools}/bin/tpm2_unseal"
+    ];
+    boot.initrd.systemd.extraBin.clevis = "${cfg.package}/bin/clevis";
+
+    boot.zfs.keyScripts = [zfsKeyScript];
+  };
+}
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 21d604bee6e3f..138dd4970fad6 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -107,7 +107,29 @@ let
     command = "${cfgZfs.package}/sbin/zfs list -Ho name,keylocation,keystatus ${toString keys}";
   };
 
-  createImportService = { pool, systemd, force, prefix ? "" }:
+  passwordFallbackKeyScript = {systemd}: ''
+    filesystem="$1"
+    echo "Falling back to password for $filesystem"
+    tries=3
+    success=false
+    while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
+      ${systemd}/bin/systemd-ask-password --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $filesystem:" | ${cfgZfs.package}/sbin/zfs load-key "$filesystem" \
+        && success=true \
+        || tries=$((tries - 1))
+    done
+    [[ $success = true ]]
+  '';
+
+  keyScripts = cfgZfs.keyScripts ++ [passwordFallbackKeyScript];
+
+  createKeyScriptPaths = {systemd}: map (scriptContent:
+          pkgs.writeShellScript "zfs-key-load-script" (
+            if isString scriptContent then scriptContent
+            else (scriptContent { inherit systemd; })
+          )
+  ) keyScripts;
+
+  createImportService = { pool, systemd, force, keyScriptPaths, prefix ? "" }:
     nameValuePair "zfs-import-${pool}" {
       description = "Import ZFS pool \"${pool}\"";
       # We wait for systemd-udev-settle to ensure devices are available,
@@ -158,14 +180,7 @@ let
                 none )
                   ;;
                 prompt )
-                  tries=3
-                  success=false
-                  while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
-                    ${systemd}/bin/systemd-ask-password --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $ds:" | ${cfgZfs.package}/sbin/zfs load-key "$ds" \
-                      && success=true \
-                      || tries=$((tries - 1))
-                  done
-                  [[ $success = true ]]
+                  ${concatMapStringsSep " || " (scriptPath: "${scriptPath} \"$ds\"") keyScriptPaths}
                   ;;
                 * )
                   ${cfgZfs.package}/sbin/zfs load-key "$ds"
@@ -315,6 +330,30 @@ in
         '';
       };
 
+      keyScripts = mkOption {
+        type = types.listOf types.string;
+        default = [];
+        example = [
+          ''
+          echo invalid-password | zfs load-key "$1"
+          ''
+          ''
+          echo valid-password | zfs load-key "$1"
+          ''
+        ];
+        description = lib.mdDoc ''
+          Scripts to load encryption keys or passwords for all encrypted datasets.
+
+          Scripts should return a non-zero exit code if it failed to retrieve the key
+          and is giving up. In this case, the next script will be tried. If all
+          scripts fail, the password can be supplied through an interactive prompt.
+          Encrypted datasets should have keylocation=prompt for scripts to be tried.
+          The first argument ($1) of scripts are the dataset's name which is being unlocked.
+
+          Defaults to [], falling back to interactive password prompt.
+        '';
+      };
+
       passwordTimeout = mkOption {
         type = types.int;
         default = 0;
@@ -621,11 +660,14 @@ in
         '') rootPools));
 
         # Systemd in stage 1
-        systemd = {
+        systemd = let
+          systemdPackage = config.boot.initrd.systemd.package;
+          keyScriptPaths = createKeyScriptPaths { systemd = systemdPackage; };
+        in {
           packages = [cfgZfs.package];
-          services = listToAttrs (map (pool: createImportService {
-            inherit pool;
-            systemd = config.boot.initrd.systemd.package;
+          services = listToAttrs (map (pool: createImportService rec {
+            inherit pool keyScriptPaths;
+            systemd = systemdPackage;
             force = cfgZfs.forceImportRoot;
             prefix = "/sysroot";
           }) rootPools);
@@ -635,6 +677,7 @@ in
             # zpool and zfs are already in thanks to fsPackages
             awk = "${pkgs.gawk}/bin/awk";
           };
+          storePaths = keyScriptPaths;
         };
       };
 
@@ -708,9 +751,10 @@ in
       };
 
       systemd.services = let
-        createImportService' = pool: createImportService {
+        createImportService' = pool: createImportService rec {
           inherit pool;
           systemd = config.systemd.package;
+          keyScriptPaths = createKeyScriptPaths { inherit systemd; };
           force = cfgZfs.forceImportAll;
         };
 
