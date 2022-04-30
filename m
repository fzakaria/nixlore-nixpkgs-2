From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 00:05:09 +0000
Message-ID: <168826.rc862263093@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc862261884@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc862261884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r862263093
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -496,6 +496,23 @@ in {
> [...]
> +      repo = "u-boot-starfive";
> +      rev = "ac75aa54020412a83b61dad46c5ea15e7f9f525c";
> +      sha256 = "1idh5k1479znp24rrfa0ikgk6iv5h80zscqhi6yv5ah4czia3ip3";
> +    };
> +
> +    # Not sure how to work around this... Seems to be a binutils-related issue?
> +    NIX_CFLAGS_COMPILE = "-march=rv64gc_zicsr_zifencei";
> +    defconfig = "starfive_jh7100_starlight_smode_defconfig";

My u-boot tree is from the starfive fork rebased onto u-boot v2022.4, upstream u-boot has no support for visionfive yet.
