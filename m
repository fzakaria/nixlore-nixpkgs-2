From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 14:30:57 +0000
Message-ID: <90280.rc439835822@nixpkgs.nixlore.dev>
In-Reply-To: <90280.rc439809603@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.rc439809603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439835822
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -535,7 +540,8 @@ in
>          ''-append "$(cat ${config.system.build.toplevel}/kernel-params) init=${config.system.build.toplevel}/init regInfo=${regInfo}/registration ${consoles} $QEMU_KERNEL_PARAMS"''
>        ])
>        (mkIf cfg.useEFIBoot [
> -        "-pflash $TMPDIR/bios.bin"
> +        "-drive if=pflash,format=raw,unit=0,readonly,file=${efiFirmware}"
> +        "-drive if=pflash,format=raw,unit=1,file=$TMPDIR/EFI_VARS.fd"

Great point! I've added a new commit which treats this as state like the disk image.   Matching `virtualisation.diskImage`, I've made a new option `virtualisation.efiVars`, which defaults to `./${vmName}-efi-vars.fd`.  This way, efi vars across multiple machines that have different hostnames would not overwrite each other.
