From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 02 Apr 2021 17:04:28 +0000
Message-ID: <101454.rc606329003@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc604110542@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc604110542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r606329003
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,136 @@
> [...]
> +      owner = "hardkernel";
> +      repo = "u-boot";
> +      rev = "fac4d2da0a1b61dfdeaca0034a45151ff5983fb8";
> +      sha256 = "09s0y69ilrwnvqi1g11axsnhylq8kfljwqxdfjifa227mi0kzq37";
> +    };
> +
> +    # https://wiki.odroid.com/odroid-c2/software/building_u-boot
> +    prePatch = ''

Have you tried using `patches = [ ... ]`? I don't think it has any limitations regarding moving/creating files because it ends up calling the patch command in pretty much the same way you are, see: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L948
