From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 09:24:20 +0000
Message-ID: <90280.rc439809464@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439809464
X-GitHub-Login: lheckemann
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

Why `-monitor none`? I often rely on the monitor being available on stdio.
