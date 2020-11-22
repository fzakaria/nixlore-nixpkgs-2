From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sun, 22 Nov 2020 21:34:52 +0000
Message-ID: <101454.rc528408038@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.e219927eb74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r528408038
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -212,17 +206,116 @@ in {
> [...]
> +    ];
> +
> +    # Gracefully omit build when run on native aarch64 machines. Also provide
> +    # an empty u-boot.bin, which is safe in case someone will try to write it
> +    # to SD or eMMC card.
> +    # Due to absence of the "aml_encrypt_g12a" signing tool binary built for
> +    # aarch64 - Odroid C4 must be cross-compiled on x86_64 machine.
> +    dontBuild = stdenv.buildPlatform.isAarch64;

It seems like it would be less confusing to just add an assertion (using `assertMsg`) explaining that it must be cross-compiled.
