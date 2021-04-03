From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 03 Apr 2021 11:01:12 +0000
Message-ID: <101454.rc606651024@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc604110542@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc604110542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r606651024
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

@lopsided98, indeed,... I do remember it didn't work for me back in October and don't remember why. Now it just works. I guess I used it somehow differently.
@SuperSandro2000, even after switching to `patches = [ ... ]` there are few edits in Makefiles. I feel like preBuild would be a better place to make changes in Makefiles, let me know if you think otherwise.
