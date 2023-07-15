From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened: remove gcc10 override
Date: Sat, 15 Jul 2023 07:18:39 +0000
Message-ID: <243600.rc1264349884@nixpkgs.nixlore.dev>
In-Reply-To: <243600.patch.6e0ccfa3289e@nixpkgs.nixlore.dev>
References: <243600@nixpkgs.nixlore.dev> <243600.patch.6e0ccfa3289e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243600#discussion_r1264349884
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
> @@ -60,15 +60,15 @@ assert (versionAtLeast version "4.9");
> [...]
>    GCC_PLUGIN_STRUCTLEAK = option yes; # A port of the PaX structleak plugin
>    GCC_PLUGIN_STRUCTLEAK_BYREF_ALL = option yes; # Also cover structs passed by address
> -  GCC_PLUGIN_STACKLEAK = whenAtLeast "4.20" yes; # A port of the PaX stackleak plugin
> -  GCC_PLUGIN_RANDSTRUCT = whenOlder "5.19" yes; # A port of the PaX randstruct plugin
> -  GCC_PLUGIN_RANDSTRUCT_PERFORMANCE = whenOlder "5.19" yes;
> +  GCC_PLUGIN_STACKLEAK = whenOlder "5.4" yes; # A port of the PaX stackleak plugin
> +  GCC_PLUGIN_RANDSTRUCT = option yes; # A port of the PaX randstruct plugin
> +  GCC_PLUGIN_RANDSTRUCT_PERFORMANCE = option yes;

Oh no, messed these ones up with other changes/tests, need to amend.
