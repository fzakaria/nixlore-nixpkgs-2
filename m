From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 14:50:24 +0000
Message-ID: <222229.rc1143513045@nixpkgs.nixlore.dev>
In-Reply-To: <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143513045
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -183,6 +178,26 @@ let
> [...]
> +    }
> +
> +    ${optionalString (cfg.hinting.style != "slight")
> +      (replaceDefaultConfig "10-hinting-slight.conf" "10-hinting-${cfg.hinting.style}.conf")
> +    }
> +
> +    ${optionalString (cfg.subpixel.rgba != "none")
> +      (replaceDefaultConfig "10-sub-pixel.conf" "10-sub-pixel-${cfg.subpixel.rgba}.conf")

`10-sub-pixel.conf` should be `10-sub-pixel-none.conf`

```
result/etc/fonts/conf.d
├── 10-hinting-slight.conf -> ../../../share/fontconfig/conf.avail/10-hinting-slight.conf
├── 10-scale-bitmap-fonts.conf -> ../../../share/fontconfig/conf.avail/10-scale-bitmap-fonts.conf
├── 10-sub-pixel-none.conf -> ../../../share/fontconfig/conf.avail/10-sub-pixel-none.conf
├── 10-yes-antialias.conf -> ../../../share/fontconfig/conf.avail/10-yes-antialias.conf
├── 11-lcdfilter-default.conf -> ../../../share/fontconfig/conf.avail/11-lcdfilter-default.conf
├── 20-unhint-small-vera.conf -> ../../../share/fontconfig/conf.avail/20-unhint-small-vera.conf
├── 30-metric-aliases.conf -> ../../../share/fontconfig/conf.avail/30-metric-aliases.conf
├── 40-nonlatin.conf -> ../../../share/fontconfig/conf.avail/40-nonlatin.conf
├── 45-generic.conf -> ../../../share/fontconfig/conf.avail/45-generic.conf
├── 45-latin.conf -> ../../../share/fontconfig/conf.avail/45-latin.conf
├── 48-spacing.conf -> ../../../share/fontconfig/conf.avail/48-spacing.conf
├── 49-sansserif.conf -> ../../../share/fontconfig/conf.avail/49-sansserif.conf
├── 50-user.conf -> ../../../share/fontconfig/conf.avail/50-user.conf
├── 51-local.conf -> ../../../share/fontconfig/conf.avail/51-local.conf
├── 60-generic.conf -> ../../../share/fontconfig/conf.avail/60-generic.conf
├── 60-latin.conf -> ../../../share/fontconfig/conf.avail/60-latin.conf
├── 65-fonts-persian.conf -> ../../../share/fontconfig/conf.avail/65-fonts-persian.conf
├── 65-nonlatin.conf -> ../../../share/fontconfig/conf.avail/65-nonlatin.conf
├── 69-unifont.conf -> ../../../share/fontconfig/conf.avail/69-unifont.conf
├── 80-delicious.conf -> ../../../share/fontconfig/conf.avail/80-delicious.conf
├── 90-synthetic.conf -> ../../../share/fontconfig/conf.avail/90-synthetic.conf
```
