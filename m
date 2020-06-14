From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 14:28:11 +0000
Message-ID: <90280.rc439835551@nixpkgs.nixlore.dev>
In-Reply-To: <90280.rc439809464@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.rc439809464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439835551
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -147,18 +151,19 @@ let
> [...]
>                '' else ''
>                ''}
>              '';
>            buildInputs = [ pkgs.utillinux ];
> -          QEMU_OPTS = if cfg.useEFIBoot
> -                      then "-pflash $out/bios.bin -nographic -serial pty"
> -                      else "-nographic -serial pty";
> +          QEMU_OPTS = "-nographic -serial stdio -monitor none"

Keep in mind that this is just for the boot disk / EFI vars generation. These `QEMU_OPTS` would not apply to the VM an end-user might use.

I switched `-serial` to `stdio` since when using `pty` there is no visible output in the nix logs. This makes debugging the script below much more difficult, since you can't see any error messages.

`-monitor` defaults to `stdio` which conflicts with `-serial stdio`, which is why I disabled it here.
