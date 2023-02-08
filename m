From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-initrd-ng: support wrapped executables
Date: Wed, 08 Feb 2023 23:24:02 +0000
Message-ID: <215381.rc1100786043@nixpkgs.nixlore.dev>
In-Reply-To: <215381.rc1100740619@nixpkgs.nixlore.dev>
References: <215381@nixpkgs.nixlore.dev> <215381.rc1100740619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215381#discussion_r1100786043
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -428,8 +428,8 @@ in {
>          "${cfg.package}/lib/cryptsetup/libcryptsetup-token-systemd-fido2.so"
>          "${pkgs.libfido2}/lib/libfido2.so.1"
>  
> -        # the unwrapped systemd-cryptsetup executable
> -        "${cfg.package}/lib/systemd/.systemd-cryptsetup-wrapped"
> +        # the systemd-cryptsetup executable
> +        "${cfg.package}/lib/systemd/systemd-cryptsetup"

It looks like it came from https://github.com/NixOS/nixpkgs/pull/189676. I assume because they ran into the wrapped issue but they added it to the systemd-initrd module instead of the LUKS one for some reason

@zhaofengli Was there a reason for adding the wrapped executable here or can it be removed now that make-initrd-ng supports wrapped files with this PR?
