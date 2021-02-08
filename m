From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Mon, 08 Feb 2021 08:26:18 +0000
Message-ID: <101454.rc571854778@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc571298908@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc571298908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r571854778
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,142 @@
> [...]
> +      repo = "u-boot";
> +      rev = "fac4d2da0a1b61dfdeaca0034a45151ff5983fb8";
> +      sha256 = "09s0y69ilrwnvqi1g11axsnhylq8kfljwqxdfjifa227mi0kzq37";
> +    };
> +
> +    # https://wiki.odroid.com/odroid-c2/software/building_u-boot
> +    prePatch = ''
> +      patch -p1 < ${fetchpatch {

This is almost the way it was before the last commit. I did think about just making a copy over, though I decided to keep a little more control here. I don't anticipate there will be any other change as the last one is dated to Feb 2017. And if there will be I do want to know what it is.
That said it is not an issue to maintain it, and in case we need to add a patch - we have a control in a way we don't get anything creepy and this new change won't break anything unexpectedly.
