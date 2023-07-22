From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:41:19 +0000
Message-ID: <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/67f46c173ecdb17b36b0eaa8026e9af3494280ce
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS module to enable "multiple bootloaders" at the same time.

They all will be installed one by one in the reverse order as they are specified to
let users append new bootloaders from multiple locations.
---
 nixos/modules/module-list.nix                 |   1 +
 .../activation/switch-to-configuration.pl     |   2 +-
 .../modules/system/boot/loader/bootloaders.md | 109 ++++++++++++++++++
 .../system/boot/loader/bootloaders.nix        |  41 +++++++
 nixos/modules/system/boot/loader/efi.nix      |   8 +-
 .../system/boot/loader/external/external.nix  |  19 ++-
 .../generations-dir/generations-dir.nix       |  12 +-
 .../generic-extlinux-compatible/default.nix   |  12 +-
 .../modules/system/boot/loader/grub/grub.nix  |  21 ++--
 .../boot/loader/init-script/init-script.nix   |  12 +-
 .../boot/loader/raspberrypi/raspberrypi.nix   |  12 +-
 .../boot/loader/systemd-boot/systemd-boot.nix |  18 +--
 nixos/modules/system/boot/stage-1.nix         |  21 +---
 .../system/boot/systemd/initrd-secrets.nix    |  10 +-
 14 files changed, 224 insertions(+), 74 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/bootloaders.md
 create mode 100644 nixos/modules/system/boot/loader/bootloaders.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2996da3c2d55..c7d68134b946 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1465,6 +1465,7 @@
   ./system/boot/initrd-ssh.nix
   ./system/boot/kernel.nix
   ./system/boot/kexec.nix
+  ./system/boot/loader/bootloaders.nix
   ./system/boot/loader/efi.nix
   ./system/boot/loader/generations-dir/generations-dir.nix
   ./system/boot/loader/generic-extlinux-compatible
diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index ba45231465fb..f91c1e2929bd 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -99,7 +99,7 @@ openlog("nixos", "", LOG_USER);
 # Install or update the bootloader.
 if ($action eq "switch" || $action eq "boot") {
     chomp(my $install_boot_loader = <<'EOFBOOTLOADER');
-@installBootLoader@
+@installBootLoader@/bin/nixos-install-bootloader
 EOFBOOTLOADER
     system("$install_boot_loader $toplevel") == 0 or exit 1;
 }
diff --git a/nixos/modules/system/boot/loader/bootloaders.md b/nixos/modules/system/boot/loader/bootloaders.md
new file mode 100644
index 000000000000..e6c3c0c6d137
--- /dev/null
+++ b/nixos/modules/system/boot/loader/bootloaders.md
@@ -0,0 +1,109 @@
+# Bootloaders in NixOS {#sec-bootloaders}
+
+NixOS can boot in multiple ways:
+
+- Direct boot of kernel and initrd, see [QEMU Direct Boot](https://qemu-project.gitlab.io/qemu/system/linuxboot.html) or [LinuxBoot](https://www.linuxboot.org/)
+- Network boot via [iPXE](https://ipxe.org/), [PXE](https://en.wikipedia.org/wiki/Preboot_Execution_Environment)
+- Media boot via CDROMs, DVDs, USBs, SD cards or any "removable media" of the same nature
+  - via UEFI
+  - via legacy BIOS
+  - via a generic-extlinux-compatible configuration file
+
+For each of this option, NixOS may or may not support a specific bootloader backend, for example:
+
+- GRUB supports legacy BIOS and UEFI but not generic-extlinux-compatible configuration files
+- systemd-boot supports only UEFI and relies on a working UEFI implementation for many things
+- generic-extlinux-compatible is useful for systems like Raspberry Pi or similar
+
+## Installing multiple bootloaders at once {#sec-bootloaders-multiple}
+
+NixOS supports installing multiple bootloaders at once, but most users will only need one bootloader,
+and most NixOS installers will do that.
+
+Nevertheless, there are situations where it is desirable to install multiple bootloaders at once inside one system,
+for example:
+
+- an ISO image with GRUB as legacy bootloader and systemd-boot as UEFI bootloader.
+- an ISO image with systemd-boot as the UEFI bootloader and generic-extlinux-compatible configuration file for any firmware that does not work with UEFI by default, like U-Boot based system.
+
+## How to add a new bootloader ? {#sec-add-new-bootloader}
+
+This section contains implementation guidance on how to add a new bootloader to nixpkgs or to your own configuration.
+
+Supporting a new bootloader for NixOS does not require adding it to nixpkgs explicitly, all you have to do is design a NixOS module adhering to the bootloader interface, here's a skeleton:
+
+```nix
+{ config, lib, utils, ... }:
+
+let
+  inherit (lib) mkEnableOption mkIf;
+  cfg = config.boot.loader.myNewBootLoader;
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [ yourself ];
+  };
+
+  options.boot.loader.myNewBootLoader = utils.mkBootLoaderOption {
+    enable = mkEnableOption (lib.mdDoc "new bootloader I want to support");
+  };
+
+  config = mkIf cfg.enable {
+    boot.loader.myNewBootLoader = {
+      id = "new-bootloader";
+      installHook = "an installation script that takes a top-level path as an argument";
+      supportsInitrdSecrets = mkForce false; # does it support the initrd secrets feature or not?
+    };
+  };
+}
+```
+
+Once you register this NixOS module in your configuration, you can use `boot.loader.myNewBootLoader.enable = true;` to use it.
+
+### Installation script {#sec-add-new-bootloader-installation-script}
+
+The installation script can be any binary that receives the system top-level as an argument.
+
+It is recommended to extract only the [bootspec document]() from that top-level
+path, i.e. `$toplevel/boot.json` and generate the boot entries based only on
+that document to avoid observing unstable pieces of data.
+
+If you need data that's not present in the bootspec document, consider setting a bootspec extension
+and/or assert for its existence at evaluation time in your NixOS module.
+
+It is recommended to consider the consequences of using an installation script
+written in a language requiring a lot of dependencies, as this implies that your
+users will have to download the final script's runtime closure, in every rebuild of their configuration they will need to also download the final script's build time closure.
+
+Certain architectures may lack of a certain language ecosystem and will be in
+trouble to use your bootloader, if it's available on their architecture.
+
+### Initrd secrets {#sec-add-new-bootloader-initrd-secrets}
+
+Initrd secrets are a bit of a special legacy feature made to avoid leaking
+secret data in the world-readable `/nix/store`. It is based on the same idea as
+of services secrets, just pass a string path instead of a path to Nix.
+
+At runtime, this string path will be evaluated and copied inside of another
+media, this media here is the initrd itself.
+
+The problem is that initrds can be made world readable by mistake, can be read
+from another operating system and are unprotected in the boot partition by
+definition.
+
+Therefore, initrd secrets usually offer few protection except the one of hiding
+the secret data from the Nix store.
+
+You can signal if your bootloader installation scripts knows how to process
+existing initrd secrets and synthesize them in the final bootloader files you
+will write.
+
+In that case, you will be expected to process either the bootspec document
+containing one of the standard extension for initrd secrets or the original
+`initrdSecrets` field **or** the NixOS module containing initrd secrets.
+
+Note that initrd secrets are **optional** and you should not assume they are always present.
+
+Consider leaving the initrd pristine instead of applying all the time a
+modification to the initrd even in case of no initrd secret. This makes it
+easier to relate the initrd on a boot partition and its Nix store counterpart.
diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
new file mode 100644
index 000000000000..f1949524ffe5
--- /dev/null
+++ b/nixos/modules/system/boot/loader/bootloaders.nix
@@ -0,0 +1,41 @@
+{ config, options, lib, pkgs, utils, ... }:
+let
+  inherit (lib) literalMD mkOption filterAttrs types mkIf;
+  loaders = config.boot.loader;
+  foldEnabledBootloaders = fn: start:
+    lib.lists.foldl fn start
+    (builtins.attrValues (filterAttrs (utils.enabledBootloader options.boot.loader) loaders));
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [ raitobezarius ];
+    doc = ./bootloaders.md;
+  };
+
+  options = {
+    boot.loaderId = mkOption {
+      type = types.str;
+      default = foldEnabledBootloaders (builder: previousId: "${previousId}.${builder.id}") "";
+      defaultText = literalMD "period-separated list of enabled bootloaders";
+      example = "systemd-boot.grub";
+      description = lib.mdDoc ''
+        Current bootloader identifier, this is the concatenation of
+        all enabled bootloader IDs with . separating them.
+      '';
+    };
+  };
+
+  config = {
+    system.build = let
+      composedInnerBuilderScript =
+        foldEnabledBootloaders (script: builder: ''
+            # Installation procedure for ${builder.id}
+            ${builder.installHook} "$@"
+        '') "";
+    in
+    {
+      boot.loader.id = config.boot.loader.loaderId;
+      installBootLoader = pkgs.writeShellScriptBin "nixos-install-bootloader" composedInnerBuilderScript;
+    };
+  };
+}
diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index 2661f362249d..69b02564c85e 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -1,9 +1,13 @@
-{ lib, ... }:
+{ utils, lib, ... }:
 
 with lib;
 
 {
-  options.boot.loader.efi = {
+  options.boot.loader.efi = utils.mkBootLoaderOption {
+    enable = mkOption {
+      default = false;
+      internal = true;
+    };
 
     canTouchEfiVariables = mkOption {
       default = false;
diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index 78982356a9ea..fbbcf264319e 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, utils, ... }:
 
 with lib;
 
@@ -11,8 +11,13 @@ in
     doc = ./external.md;
   };
 
-  options.boot.loader.external = {
-    enable = mkEnableOption (lib.mdDoc "using an external tool to install your bootloader");
+  options.boot.loader.external = utils.mkBootLoaderOption {
+    enable = mkEnableOption (lib.mdDoc "use an external tool to install your bootloader");
+
+    id = mkOption {
+      type = types.str;
+      description = lib.mdDoc "Identifier of this external bootloader for metadata";
+    };
 
     installHook = mkOption {
       type = with types; path;
@@ -25,12 +30,6 @@ in
   };
 
   config = mkIf cfg.enable {
-    boot.loader = {
-      grub.enable = mkDefault false;
-      systemd-boot.enable = mkDefault false;
-      supportsInitrdSecrets = mkDefault false;
-    };
-
-    system.build.installBootLoader = cfg.installHook;
+    boot.loader.external.supportsInitrdSecrets = mkDefault false;
   };
 }
diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
index 5ace5dd06fd4..bf4768aab110 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -17,7 +17,7 @@ in
 {
   options = {
 
-    boot.loader.generationsDir = {
+    boot.loader.generationsDir = utils.mkBootLoaderOption {
 
       enable = mkOption {
         default = false;
@@ -53,10 +53,10 @@ in
 
 
   config = mkIf config.boot.loader.generationsDir.enable {
-
-    system.build.installBootLoader = generationsDirBuilder;
-    system.boot.loader.id = "generationsDir";
+    boot.loader.generationsDir = {
+      installHook = generationsDirBuilder;
+      id = "generationsDir";
+    };
     system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.linux-kernel.target;
-
   };
 }
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 13df60907116..074fcce0425f 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -7,7 +7,7 @@ let
   dtCfg = config.hardware.deviceTree;
   cfg = blCfg.generic-extlinux-compatible;
 
-  timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
+  timeoutStr = if blCfg.defaults.timeout == null then "-1" else toString blCfg.defaults.timeout;
 
   # The builder used to write during system activation
   builder = import ./extlinux-conf-builder.nix { inherit pkgs; };
@@ -16,7 +16,7 @@ let
 in
 {
   options = {
-    boot.loader.generic-extlinux-compatible = {
+    boot.loader.generic-extlinux-compatible = utils.mkBootLoaderOption {
       enable = mkOption {
         default = false;
         type = types.bool;
@@ -74,8 +74,10 @@ in
       + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
   in
     mkIf cfg.enable {
-      system.build.installBootLoader = "${builder} ${builderArgs} -c";
-      system.boot.loader.id = "generic-extlinux-compatible";
+      boot.loader.generic-extlinux-compatible = {
+        id = "generic-extlinux-compatible";
+        installHook = "${builder} ${builderArgs} -c";
+      };
 
       boot.loader.generic-extlinux-compatible.populateCmd = "${populateBuilder} ${builderArgs}";
     };
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 0556c875241a..1554b7f06b43 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -1,4 +1,4 @@
-{ config, options, lib, pkgs, ... }:
+{ config, options, lib, pkgs, utils, ... }:
 
 let
   inherit (lib)
@@ -77,7 +77,7 @@ let
       bootPath = args.path;
       storePath = config.boot.loader.grub.storePath;
       bootloaderId = if args.efiBootloaderId == null then "${config.system.nixos.distroName}${efiSysMountPoint'}" else args.efiBootloaderId;
-      timeout = if config.boot.loader.timeout == null then -1 else config.boot.loader.timeout;
+      timeout = if config.boot.loader.defaults.timeout == null then -1 else config.boot.loader.defaults.timeout;
       theme = f cfg.theme;
       inherit efiSysMountPoint;
       inherit (args) devices;
@@ -120,8 +120,7 @@ in
 
   options = {
 
-    boot.loader.grub = {
-
+    boot.loader.grub = utils.mkBootLoaderOption {
       enable = mkOption {
         default = !config.boot.isContainer;
         defaultText = literalExpression "!config.boot.isContainer";
@@ -719,14 +718,16 @@ in
         { path = "/boot"; inherit (cfg) devices; inherit (efi) efiSysMountPoint; }
       ];
 
-      boot.loader.supportsInitrdSecrets = true;
-
       system.systemBuilderArgs.configurationName = cfg.configurationName;
       system.systemBuilderCommands = ''
         echo -n "$configurationName" > $out/configuration-name
       '';
 
-      system.build.installBootLoader =
+      system.build.grub = grub;
+      boot.loader.grub = {
+        id = "grub";
+        supportsInitrdSecrets = true;
+        installHook =
         let
           install-grub-pl = pkgs.substituteAll {
             src = ./install-grub.pl;
@@ -747,11 +748,7 @@ in
         ${perl}/bin/perl ${install-grub-pl} ${grubConfig args} $@
       '') + cfg.extraInstallCommands);
 
-      system.build.grub = grub;
-
-      # Common attribute for boot loaders so only one of them can be
-      # set at once.
-      system.boot.loader.id = "grub";
+      };
 
       environment.systemPackages = optional (grub != null) grub;
 
diff --git a/nixos/modules/system/boot/loader/init-script/init-script.nix b/nixos/modules/system/boot/loader/init-script/init-script.nix
index 4d33ed6b665b..099af0fc93cd 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script.nix
+++ b/nixos/modules/system/boot/loader/init-script/init-script.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -20,8 +20,7 @@ in
 
   options = {
 
-    boot.loader.initScript = {
-
+    boot.loader.initScript = utils.mkBootLoaderOption {
       enable = mkOption {
         default = false;
         type = types.bool;
@@ -44,9 +43,10 @@ in
   ###### implementation
 
   config = mkIf config.boot.loader.initScript.enable {
-
-    system.build.installBootLoader = initScriptBuilder;
-
+    boot.loader.initScript = {
+      id = "init-script";
+      installHook = initScriptBuilder;
+    };
   };
 
 }
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 9c9bee93de8a..cee647a4d5f7 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -15,7 +15,7 @@ let
       "${builderGeneric} -c";
 
   blCfg = config.boot.loader;
-  timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
+  timeoutStr = if blCfg.defaults.timeout == null then "-1" else toString blCfg.defaults.timeout;
 
   isAarch64 = pkgs.stdenv.hostPlatform.isAarch64;
   optional = pkgs.lib.optionalString;
@@ -44,7 +44,7 @@ in
 {
   options = {
 
-    boot.loader.raspberryPi = {
+    boot.loader.raspberryPi = utils.mkBootLoaderOption {
       enable = mkOption {
         default = false;
         type = types.bool;
@@ -143,8 +143,10 @@ in
         message = "Only Raspberry Pi >= 3 supports aarch64.";
       };
 
-      system.build.installBootLoader = builder;
-      system.boot.loader.id = "raspberrypi";
+      boot.loader.raspberryPi = {
+        id = "raspberrypi";
+        installHook = builder;
+      };
       system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.linux-kernel.target;
     })
   ];
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index ea4553b8208f..d9cc7201a73d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -20,7 +20,7 @@ let
 
     nix = config.nix.package.out;
 
-    timeout = optionalString (config.boot.loader.timeout != null) config.boot.loader.timeout;
+    timeout = optionalString (config.boot.loader.defaults.timeout != null) config.boot.loader.defaults.timeout;
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
@@ -74,7 +74,7 @@ in {
     [ (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "enable" ] [ "boot" "loader" "systemd-boot" "enable" ])
     ];
 
-  options.boot.loader.systemd-boot = {
+  options.boot.loader.systemd-boot = utils.mkBootLoaderOption {
     enable = mkOption {
       default = false;
 
@@ -276,8 +276,6 @@ in {
 
     boot.loader.grub.enable = mkDefault false;
 
-    boot.loader.supportsInitrdSecrets = true;
-
     boot.loader.systemd-boot.extraFiles = mkMerge [
       (mkIf cfg.memtest86.enable {
         "efi/memtest86/memtest.efi" = "${pkgs.memtest86plus.efi}";
@@ -302,11 +300,13 @@ in {
       })
     ];
 
-    system = {
-      build.installBootLoader = finalSystemdBootBuilder;
-
-      boot.loader.id = "systemd-boot";
+    boot.loader.systemd-boot = {
+      id = "systemd-boot";
+      installHook = finalSystemdBootBuilder;
+      supportsInitrdSecrets = true;
+    };
 
+    system = {
       requiredKernelConfig = with config.lib.kernelConfig; [
         (isYes "EFI_STUB")
       ];
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index e990aeea7a14..ee14194df907 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -3,7 +3,7 @@
 # the modules necessary to mount the root file system, then calls the
 # init in the root file system to start the second boot stage.
 
-{ config, lib, utils, pkgs, ... }:
+{ config, options, lib, utils, pkgs, ... }:
 
 with lib;
 
@@ -16,6 +16,9 @@ let
   modulesTree = config.system.modulesTree.override { name = kernel-name + "-modules"; };
   firmware = config.hardware.firmware;
 
+  enabledBootloaders = builtins.attrValues (filterAttrs (utils.enabledBootloader options.boot.loader) config.boot.loader);
+  # It's all or nothing, either everyone supports it, either no one.
+  supportsInitrdSecrets = builtins.all (bl: bl.supportsInitrdSecrets) enabledBootloaders;
 
   # Determine the set of modules that we need to mount the root FS.
   modulesClosure = pkgs.makeModulesClosure {
@@ -157,7 +160,7 @@ let
       # Copy secrets if needed.
       #
       # TODO: move out to a separate script; see #85000.
-      ${optionalString (!config.boot.loader.supportsInitrdSecrets)
+      ${optionalString (!supportsInitrdSecrets)
           (concatStringsSep "\n" (mapAttrsToList (dest: source:
              let source' = if source == null then dest else source; in
                ''
@@ -652,18 +655,6 @@ in
         '';
     };
 
-    boot.loader.supportsInitrdSecrets = mkOption
-      { internal = true;
-        default = false;
-        type = types.bool;
-        description =
-          lib.mdDoc ''
-            Whether the bootloader setup runs append-initrd-secrets.
-            If not, any needed secrets must be copied into the initrd
-            and thus added to the store.
-          '';
-      };
-
     fileSystems = mkOption {
       type = with lib.types; attrsOf (submodule {
         options.neededForBoot = mkOption {
@@ -694,7 +685,7 @@ in
           + " Old \"x:y\" style is no longer supported.";
       }
       # TODO: remove when #85000 is fixed
-      { assertion = !config.boot.loader.supportsInitrdSecrets ->
+      { assertion = !supportsInitrdSecrets ->
           all (source:
             builtins.isPath source ||
             (builtins.isString source && hasPrefix builtins.storeDir source))
diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
index d375238aa146..1f0138c5bce6 100644
--- a/nixos/modules/system/boot/systemd/initrd-secrets.nix
+++ b/nixos/modules/system/boot/systemd/initrd-secrets.nix
@@ -1,9 +1,13 @@
-{ config, pkgs, lib, ... }:
-
+{ config, options, utils, pkgs, lib, ... }:
+let
+  enabledBootloaders = builtins.attrNames (lib.filterAttrs (utils.enabledBootloader options.boot.loader) config.boot.loader);
+  # It's all or nothing, either everyone supports it, either no one.
+  supportsInitrdSecrets = builtins.all (bl: bl.supportsInitrdSecrets) enabledBootloaders;
+in
 {
   config = lib.mkIf (config.boot.initrd.enable && config.boot.initrd.systemd.enable) {
     # Copy secrets into the initrd if they cannot be appended
-    boot.initrd.systemd.contents = lib.mkIf (!config.boot.loader.supportsInitrdSecrets)
+    boot.initrd.systemd.contents = lib.mkIf (!supportsInitrdSecrets)
       (lib.mapAttrs' (dest: source: lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }) config.boot.initrd.secrets);
 
     # Copy secrets to their respective locations
