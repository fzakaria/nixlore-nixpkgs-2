From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Thu, 17 Dec 2020 11:02:34 +0000
Message-ID: <105777.rc545001223@nixpkgs.nixlore.dev>
In-Reply-To: <105777.patch.4837db5cc581@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.patch.4837db5cc581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r545001223
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -654,7 +654,10 @@ let
>  
>        MODULE_COMPRESS    = yes;
>        MODULE_COMPRESS_XZ = yes;
> -      KERNEL_XZ          = yes;
> +
> +      # use zstd for kernel compression if newer than 5.9, else xz.
> +      KERNEL_XZ          = { optional = true; tristate = whenOlder "5.9" "y";};
> +      KERNEL_ZSTD        = { optional = true; tristate = whenAtLeast "5.9" "y";};

I don't think `optional` is necessary here, since the version check already ensures that it's available, and we probably have some other issue if it's still not available.
