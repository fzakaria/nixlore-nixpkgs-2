From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Mon, 08 Feb 2021 08:30:16 +0000
Message-ID: <101454.rc571857241@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc571310395@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc571310395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r571857241
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -217,17 +206,95 @@ in {
> [...]
> +      "${firmwareOdroidC2}/sd_fusing.sh" "${firmwareOdroidC2}/bl1.bin.hardkernel"
> +    ];
> +    extraMeta.platforms = ["aarch64-linux"];
> +  };
> +
> +  ubootOdroidC4 = let in
> +  assert
> +    (lib.assertMsg (!stdenv.buildPlatform.isAarch64)

Makes perfect sense.
