From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 14:48:52 +0000
Message-ID: <222229.rc1143510547@nixpkgs.nixlore.dev>
In-Reply-To: <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143510547
X-GitHub-Login: jtojnar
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

Hmm, it’s weird that there is no `11-lcdfilter-none.conf`. I wonder if it is fine to not define it.
