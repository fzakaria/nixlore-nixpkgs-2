From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 14:58:20 +0000
Message-ID: <222229.rc1143526260@nixpkgs.nixlore.dev>
In-Reply-To: <222229.rc1143510547@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.rc1143510547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143526260
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -183,6 +178,26 @@ let
> [...]
> +      (replaceDefaultConfig "10-sub-pixel.conf" "10-sub-pixel-${cfg.subpixel.rgba}.conf")
> +    }
> +
> +    ${optionalString (cfg.subpixel.lcdfilter != "default" && cfg.subpixel.lcdfilter != "none")
> +      (replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.rgba}.conf")
> +    }
> +
> +    ${optionalString (cfg.subpixel.lcdfilter == "none") ''

I created an MR at upstream. I can backport this if desirable.

https://gitlab.freedesktop.org/fontconfig/fontconfig/-/merge_requests/268
