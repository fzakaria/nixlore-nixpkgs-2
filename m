From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/virtualisation/qemu-vm: add support for arbitrary firmwares
Date: Sat, 16 Sep 2023 02:07:27 +0000
Message-ID: <255404.patch.7c7e566e88a8@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/7c7e566e88a8b6e96e8537aba7596d16cfe4349f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing tests, we test:

* userspace
* bootloader

And now, we will be able to specify the firmware, so we can test also this part of a system.

Currently, we had the capability to test for 3+ firmwares:

- SeaBIOS, built-in in QEMU, nothing to do
- UEFI, via OVMF (EDK2 project), turn on the useEFIBoot knob and adjust the `virtualisation.efi` config space.
- Custom BIOS, e.g. qboot, set `virtualisation.bios`

Now, we will be able to test for 4+ firmwares with the new addition that is U-Boot.

U-Boot is more than a custom BIOS given the fact we can also make use of it in UEFI mode or with Secure Boot.
Therefore, we start a `virtualisation.uboot` config space to take this into account.

On the long run, we should merge the `virtualisation.bios` to make it difficult to represent illegal states, e.g.
custom BIOS != U-Boot && custom BIOS != null.
---
 nixos/modules/virtualisation/qemu-vm.nix | 55 +++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 74c3e1ecd03f..e8b436629e60 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -827,6 +827,26 @@ in
           '';
         };
 
+    virtualisation.firmware =
+      mkOption {
+        type = types.enum [ "seabios" "ovmf" "uboot" "custom-bios" ];
+        default = "seabios";
+        description =
+          lib.mdDoc ''
+            Firmware used by QEMU during runtime.
+
+            If you want legacy BIOS, use SeaBIOS.
+            If you want "vanilla UEFI", aim for OVMF (Open Virtual Machine Framework) from EDK2/TianoCore.
+            If you want embedded firmware, aim for U-Boot which can also support UEFI.
+            If you have a custom BIOS, you can use the bios option to provide the binary.
+
+            By default:
+
+            - under UEFI, you will have OVMF,
+            - otherwise you will get the QEMU built-in SeaBIOS.
+            '';
+      };
+
     virtualisation.efi = {
       OVMF = mkOption {
         type = types.package;
@@ -862,6 +882,25 @@ in
       };
     };
 
+    virtualisation.uboot = {
+      package = mkOption {
+        type = types.package;
+        default = pkgs.ubootQemuX86;
+        description = lib.mdDoc "U-Boot firmware package, defaults to QEMU x86 one";
+      };
+
+      firmware = mkOption {
+        type = types.str;
+        default = cfg.uboot.package.firmware;
+        example = "u-boot.rom";
+        defaultText = literalExpression "cfg.uboot.package.firmware";
+        description =
+          lib.mdDoc ''
+            Firmware binary for U-Boot, defaults to the name declared by the package.
+            '';
+      };
+    };
+
     virtualisation.useDefaultFilesystems =
       mkOption {
         type = types.bool;
@@ -949,6 +988,17 @@ in
                 If you have a more advanced usecase, please open an issue or a pull request.
               '';
           }
+          {
+            assertion = cfg.bios != null -> cfg.firmware == "custom-bios";
+            message =
+              ''
+                You specified a BIOS without specifying `virtualisation.firmware`
+                to be `custom-bios`.
+
+                This is necessary as we make no assumption on what is the BIOS
+                and feed it to QEMU directly.
+                '';
+          }
         ];
 
     warnings =
@@ -1088,13 +1138,16 @@ in
         "-initrd ${cfg.directBoot.initrd}"
         ''-append "$(cat ${config.system.build.toplevel}/kernel-params) init=${config.system.build.toplevel}/init regInfo=${regInfo}/registration ${consoles} $QEMU_KERNEL_PARAMS"''
       ])
-      (mkIf cfg.useEFIBoot [
+      (mkIf (cfg.useEFIBoot && cfg.firmware == "ovmf") [
         "-drive if=pflash,format=raw,unit=0,readonly=on,file=${cfg.efi.firmware}"
         "-drive if=pflash,format=raw,unit=1,readonly=off,file=$NIX_EFI_VARS"
       ])
       (mkIf (cfg.bios != null) [
         "-bios ${cfg.bios}/bios.bin"
       ])
+      (mkIf (cfg.firmware == "uboot") [
+        "-bios ${cfg.uboot.package}/${cfg.uboot.firmware}"
+      ])
       (mkIf (!cfg.graphics) [
         "-nographic"
       ])
