From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanup kernel options
Date: Sun, 20 Nov 2022 17:55:09 +0000
Message-ID: <141505.rc1027328455@nixpkgs.nixlore.dev>
In-Reply-To: <141505.patch.d4d709c2e56d@nixpkgs.nixlore.dev>
References: <141505@nixpkgs.nixlore.dev> <141505.patch.d4d709c2e56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141505#discussion_r1027328455
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -597,10 +597,11 @@ let
> [...]
> -      XEN_SELFBALLOONING          = option yes;
> -      XEN_STUB                    = option yes;
> -      XEN_TMEM                    = option yes;
> +      XEN_SCRUB_PAGES             = { optional = true; tristate = whenOlder "4.19" "y"; };
> +      XEN_SCRUB_PAGES_DEFAULT     = { optional = true; tristate = whenAtLeast "4.19" "y"; };
> +      XEN_SELFBALLOONING          = { optional = true; tristate = whenOlder "5.3" "y"; };
> +      XEN_STUB                    = { optional = true; tristate = whenOlder "5.13" "y"; };
> +      XEN_TMEM                    = { optional = true; tristate = whenOlder "5.3" "y"; };

why not `whenOlder x (option yes)`?
