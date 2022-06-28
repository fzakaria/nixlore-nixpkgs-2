From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module request: virtualisation -- ESXi image, guest support
Date: Tue, 28 Jun 2022 16:17:45 +0000
Message-ID: <94104.c1168929731@nixpkgs.nixlore.dev>
In-Reply-To: <94104@nixpkgs.nixlore.dev>
References: <94104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94104#issuecomment-1168929731
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had success in modifying the [virtualbox-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/virtualbox-image.nix) by replacing SATA with SCSI -- I plan on making it more generic and opening a PR in a bit. For now I just copied the virtualbox-image.nix (and added it to my flake, the `"${nixpkgs}/..."` is like using `<nixpkgs/...>` in impure evaluation mode) and did these modifications:
```diff
--- /nix/pkgs/nixos/modules/virtualisation/virtualbox-image.nix	2022-02-16 10:39:53.091710499 +0000
+++ vmware-ova.nix	2022-06-28 17:30:02.213422098 +0100
@@ -1,3 +1,10 @@
+# This is a copy of
+# ${nixpkgs}/nixos/modules/virtualisation/virtualbox-image.nix
+# The important change from there is
+# - Using SCSI not SATA for the disk controller
+# - Putting in the VirtualBox compatibility field into the OVA
+
+{ nixpkgs, ... } @ flake-args:
 { config, lib, pkgs, ... }:

 with lib;
@@ -53,6 +61,14 @@
           The file name of the VirtualBox appliance.
         '';
       };
+      vmx = mkOption {
+        type = types.str;
+        default = "vmx-14";
+        example = "vmx-9";
+        description = ''
+          The VMware hardware version, see https://kb.vmware.com/s/article/1003746.
+        '';
+      };
       params = mkOption {
         type = with types; attrsOf (oneOf [ str int bool (listOf str) ]);
         example = {
@@ -130,7 +149,7 @@
       (mkIf (pkgs.stdenv.hostPlatform.system == "i686-linux") { pae = "on"; })
     ];

-    system.build.virtualBoxOVA = import ../../lib/make-disk-image.nix {
+    system.build.virtualBoxOVA = import "${nixpkgs}/nixos/lib/make-disk-image.nix" {
       name = cfg.vmDerivationName;

       inherit pkgs lib config;
@@ -167,11 +186,11 @@
           VBoxManage modifyvm "$vmName" \
             --memory ${toString cfg.memorySize} \
             ${lib.cli.toGNUCommandLineShell { } cfg.params}
-          VBoxManage storagectl "$vmName" --name SATA --add sata --portcount 4 --bootable on --hostiocache on
-          VBoxManage storageattach "$vmName" --storagectl SATA --port 0 --device 0 --type hdd \
+          VBoxManage storagectl "$vmName" --name SCSI --add scsi --portcount 16 --bootable on --hostiocache on
+          VBoxManage storageattach "$vmName" --storagectl SCSI --port 0 --device 0 --type hdd \
             --medium disk.vmdk
           ${optionalString (cfg.extraDisk != null) ''
-            VBoxManage storageattach "$vmName" --storagectl SATA --port 1 --device 0 --type hdd \
+            VBoxManage storageattach "$vmName" --storagectl SCSI --port 1 --device 0 --type hdd \
             --medium data-disk.vmdk
           ''}

@@ -179,6 +198,7 @@
           mkdir -p $out
           fn="$out/${cfg.vmFileName}"
           VBoxManage export "$vmName" --output "$fn" --options manifest ${escapeShellArgs cfg.exportParams}
+          ${pkgs.cot}/bin/cot edit-hardware $fn -v ${cfg.vmx}

           rm -v $diskImage

@@ -209,7 +229,7 @@
       size = 2048;
     }];

-    virtualisation.virtualbox.guest.enable = true;
+    virtualisation.vmware.guest.enable = true;

   };
 }

```
