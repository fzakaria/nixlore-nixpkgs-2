From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: use zstd
Date: Mon, 28 Dec 2020 13:26:23 +0000
Message-ID: <107703.rc549347454@nixpkgs.nixlore.dev>
In-Reply-To: <107703.rc549176580@nixpkgs.nixlore.dev>
References: <107703@nixpkgs.nixlore.dev> <107703.rc549176580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107703#discussion_r549347454
X-GitHub-Login: Atemu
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

Yup, works without; much simpler.
