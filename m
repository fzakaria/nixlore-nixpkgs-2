From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 09:25:50 +0000
Message-ID: <90280.rc439809603@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439809603
X-GitHub-Login: lheckemann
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

This should probably be placed in the cwd like nixos.qcow2, since it's part of the machine's state.
