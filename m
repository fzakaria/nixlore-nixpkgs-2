From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Wed, 16 Sep 2020 03:36:22 +0000
Message-ID: <97883.rc489141487@nixpkgs.nixlore.dev>
In-Reply-To: <97883.rc488361830@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.rc488361830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r489141487
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -816,6 +816,12 @@ let
> [...]
>        # See comments on https://github.com/NixOS/nixpkgs/commit/9b67ea9106102d882f53d62890468071900b9647
>        CRYPTO_AEGIS128_SIMD = whenAtLeast "5.4" no;
> +
> +      # Distros should configure the default as a kernel option.
> +      # We previously defined it on the kernel command line as cma=
> +      # The kernel command line will override a platform-specific configuration from its device tree.
> +      # https://github.com/torvalds/linux/blob/856deb866d16e29bd65952e0289066f6078af773/kernel/dma/contiguous.c#L35-L44
> +      CMA_SIZE_MBYTES = freeform "32";

Yes, though this becomes the *default*, which was previously set on the command-line. The command-line still has precedence over this value.

It is actually hard to know what value should be used! It seems basically no one is in agreement.

So for the time being I only *moved* the value so the Raspberry Pi 4B can use whatever the device tree defines.
