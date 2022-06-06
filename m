From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86+: 5.01-coreboot-002 -> 6.00-beta2
Date: Mon, 06 Jun 2022 02:12:52 +0000
Message-ID: <176049.rc889778379@nixpkgs.nixlore.dev>
In-Reply-To: <176049.rc889732460@nixpkgs.nixlore.dev>
References: <176049@nixpkgs.nixlore.dev> <176049.rc889732460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176049#discussion_r889778379
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
> @@ -1,31 +1,35 @@
> [...]
> -  NIX_CFLAGS_COMPILE = "-I. -std=gnu90";
> +  # Binaries are booted directly by BIOS/UEFI or bootloader
> +  # and should not be patched/stripped
> +  dontPatchELF = true;
> +  dontStrip = true;
>  
> -  hardeningDisable = [ "all" ];
> +  passthru.efi = "${finalAttrs.finalPackage}/memtest.efi";

Asked roberth on matrix and sounds like it should be fine here, as it's not adding another .overrideAttrs call.

The way I did it in #176312 isn't good though.
