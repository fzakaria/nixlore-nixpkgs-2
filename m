From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Wed, 22 Nov 2023 00:55:42 +0000
Message-ID: <246897.rc1401380130@nixpkgs.nixlore.dev>
In-Reply-To: <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev> <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#discussion_r1401380130
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -40,33 +42,38 @@ let
> [...]
> +  finalSystemdBootBuilder = let
> +    installDirs =
> +      if cfg.mirroredBoots != []
> +      then cfg.mirroredBoots
> +      else [efi.efiSysMountPoint];
> +  in
> +    pkgs.writeShellScript "install-systemd-boot.sh"
> +      (lib.concatMapStrings (x: "${checkedSystemdBootBuilder x} \"$@\"\n") installDirs)

I think that, like in [grub.nix](https://github.com/NixOS/nixpkgs/blob/ec6cc9c826e08ec1aa4212c40ad92eb5186a9053/nixos/modules/system/boot/loader/grub/grub.nix#L734), the usual error detection [`set -e`](https://stackoverflow.com/questions/19622198/what-does-set-e-mean-in-a-bash-script) should be activated, and maybe also [`set -u`](https://unix.stackexchange.com/questions/544993/what-does-set-u-do-in-bash-script).

Why keeping on passing `$@`? I don't see any argument neither used, [nor passed](https://github.com/NixOS/nixpkgs/blob/19cbff58383a4ae384dea4d1d0c823d72b49d614/nixos/modules/system/activation/switch-to-configuration.pl#L102) (so far).

Nitpick: here each mountpoint generates a new derivation, the mountpoint could instead be passed as an envvar `mountpoint=${escapeShellArg x} ${checkedSystemdBootBuilder}`. Again that's likely just a few derivations in practice, so just a nitpick.
