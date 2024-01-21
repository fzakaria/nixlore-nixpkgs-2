From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Sun, 21 Jan 2024 03:52:02 +0000
Message-ID: <260241.rc1460712474@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1460712474
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -30,23 +30,38 @@ let
> [...]
> +        ${pkgs.coreutils}/bin/install -D $empty_file "${bootMountPoint}/EFI/nixos/.extra-files/"${escapeShellArg n}
>        '') cfg.extraFiles)}
>  
>        ${concatStrings (mapAttrsToList (n: v: ''
> -        ${pkgs.coreutils}/bin/install -Dp "${pkgs.writeText n v}" "${efi.efiSysMountPoint}/loader/entries/"${escapeShellArg n}
> -        ${pkgs.coreutils}/bin/install -D $empty_file "${efi.efiSysMountPoint}/efi/nixos/.extra-files/loader/entries/"${escapeShellArg n}
> +        ${pkgs.coreutils}/bin/install -Dp "${pkgs.writeText n v}" "${bootMountPoint}/loader/entries/"${escapeShellArg n}
> +        ${pkgs.coreutils}/bin/install -D $empty_file "${bootMountPoint}/EFI/nixos/.extra-files/loader/entries/"${escapeShellArg n}

There are still uppercase paths here. At the risk of delaying this PR more, I introduced a variable for this path: https://github.com/NixOS/nixpkgs/commit/e28fb92c82b36875c02d000f68c9ac642da4c0d1. Feel free to cherry-pick this commit if you want. Or we can just fix these paths as of now.

There's also one last use at line 89 of the python file, but we ignore the case there anyways.
