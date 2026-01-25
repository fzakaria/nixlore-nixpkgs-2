From: "Sk7Str1p3" <Sk7Str1p3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Sun, 25 Jan 2026 17:51:37 +0000
Message-ID: <220263.rc2725774487@nixpkgs.nixlore.dev>
In-Reply-To: <220263.rc1580177486@nixpkgs.nixlore.dev>
References: <220263@nixpkgs.nixlore.dev> <220263.rc1580177486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263#discussion_r2725774487
X-GitHub-Login: Sk7Str1p3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -699,7 +747,7 @@ in
>  
>        boot.loader.grub.extraPrepareConfig =
>          concatStrings (mapAttrsToList (n: v: ''
> -          ${pkgs.coreutils}/bin/cp -pf "${v}" "@bootPath@/${n}"
> +          ${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}/"${escapeShellArg n}

This just happened to me. `memtest.bin` is being installed to ESP while its expected on another partition
