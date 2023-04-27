From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make it possible to use UEFI without bootloaders
Date: Thu, 27 Apr 2023 07:58:51 +0000
Message-ID: <228347.r1403414110@nixpkgs.nixlore.dev>
In-Reply-To: <228347@nixpkgs.nixlore.dev>
References: <228347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228347#pullrequestreview-1403414110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It might make sense to split this into `useEfiVariables` and `useEfiFirmware`.

Ultimately they don't choose boot process -- each of them controls the presence or absence of one of two flash devices (firmware and variables) in the VM to be launched.

```patch
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1002,8 +1002,10 @@ in
         "-initrd ${config.system.build.toplevel}/initrd"
         ''-append "$(cat ${config.system.build.toplevel}/kernel-params) init=${config.system.build.toplevel}/init regInfo=${regInfo}/registration ${consoles} $QEMU_KERNEL_PARAMS"''
       ])
-      (mkIf cfg.useEFIBoot [
+      (mkIf cfg.useEfiFirmware [
         "-drive if=pflash,format=raw,unit=0,readonly=on,file=${cfg.efi.firmware}"
+      ])
+      (mkIf cfg.useEfiVariables [
         "-drive if=pflash,format=raw,unit=1,readonly=off,file=$NIX_EFI_VARS"
       ])
       (mkIf (cfg.bios != null) [
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
