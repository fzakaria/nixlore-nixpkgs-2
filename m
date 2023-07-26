From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:03:30 +0000
Message-ID: <230452.rc1275524501@nixpkgs.nixlore.dev>
In-Reply-To: <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1275524501
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -366,6 +391,103 @@ in {
> [...]
> +        url = "https://raw.githubusercontent.com/armbian/build/420f16c7ead971f1c443314ef41d9a02473cf260/patch/u-boot/u-boot-rockchip64/rk3328-sdmmc_ext-node.patch";
> +        sha256 = "sha256-EHS/aBik4V4pbEU9GHhCXCBgdoExbVvUzB01KDx4zM8=";
> +      })
> +      (fetchpatch {
> +        url = "https://raw.githubusercontent.com/armbian/build/420f16c7ead971f1c443314ef41d9a02473cf260/patch/u-boot/u-boot-rockchip64/sdmmc-force-fifo-mode-in-spl.patch";
> +        sha256 = "sha256-+oy6kG/wAvd89M+ZS6a2xlKWzzdHV6UCtd1SaTmLJaI=";
> +      })
> +    ];

We want to support mainline U-Boot in Nixpkgs, having this many patches is problematic.

AFAICT this is basically adding everything needed for support in U-Boot, right?

I spot some other changes that are specific to armbian that shouldn't be needed (e.g. DT overlay "support" and other armbian-specific semantics)

Sadly, it looks like whatever work armbian is using:

 - Some changes are missing any origin information
 - They have apparently not sent this for upstreaming [(1)](https://patchwork.ozlabs.org/project/uboot/list/?series=&submitter=&state=*&q=orangepi-r1-plus&archive=both&delegate=)[(2)](https://patchwork.ozlabs.org/project/uboot/list/?series=&submitter=&state=*&q=rk3328-orangepi-r1-plus-lts&archive=both&delegate=) (*sigh*)
