From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 05 Feb 2021 23:06:58 +0000
Message-ID: <101454.rc571298908@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r571298908
X-GitHub-Login: lopsided98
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

I guess this was done to match the instructions given in that link, which tell you to use `git merge`, but it might be clearer and easier to maintain (e.g. you wouldn't need to add more patches if hardkernel ever decides to update the firmware) if you were to fetch the `u-boot_firmware` repo and just copy the firmware directories into place in the u-boot tree.
