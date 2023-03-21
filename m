From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 10:14:46 +0000
Message-ID: <222229.rc1143152367@nixpkgs.nixlore.dev>
In-Reply-To: <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143152367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -67,12 +67,6 @@ let
> [...]
> -        <edit mode="append" name="antialias">
> -          ${fcBool cfg.antialias}
> -        </edit>
> -        <edit mode="append" name="rgba">
> -          <const>${cfg.subpixel.rgba}</const>
> -        </edit>
>          <edit mode="append" name="lcdfilter">
>            <const>lcd${cfg.subpixel.lcdfilter}</const>

Ugh, looks like `lcdfilter` has been linked [since 2.13.95](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blame/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/meson.build#L51):

- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/11-lcdfilter-default.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/11-lcdfilter-legacy.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/11-lcdfilter-light.conf

And `hintstyle` [since 2.12.1](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commits/2.12.1):

- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-hinting-full.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-hinting-medium.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-hinting-none.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-hinting-slight.conf
