From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Wed, 16 Sep 2020 19:56:46 +0000
Message-ID: <97883.rc489718964@nixpkgs.nixlore.dev>
In-Reply-To: <97883.rc488361830@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.rc488361830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r489718964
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

Yes, multiple angles on that:

 1. Each board vendors should provide a device tree entry with what is needed to make them useful. Probably through an overlay. This is because some boards have *issues* that are specific! E.g. here the Pi4 can't use CMA higher than 1GiB!
 1. We can provide known useful values per-board in some manner. As it seemingly can't be universal (see previous issue)
 1. What even *is* a good universal value to use here?

Right now I really only moved the current value to a location where it has the least precedence. Let's leave *changing* the value to a further PR. I don't want this change set to start breaking things :) (even though I'm pretty sure it would be fine).
