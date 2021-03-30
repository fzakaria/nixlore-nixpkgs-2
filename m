From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Tue, 30 Mar 2021 16:26:39 +0000
Message-ID: <101454.rc604250930@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc604110542@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc604110542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r604250930
X-GitHub-Login: arapov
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

AFAIK, we have to use either prePatch or postPatch phase here so that we can explicitly call patch util to patch the sources (instead of using builtin patch func, which is not capable to move and create new files).

@SuperSandro2000, I also might not be aware of some other elegant way to apply this patches here.
