From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 18:39:01 +0000
Message-ID: <206707.rc1054708392@nixpkgs.nixlore.dev>
In-Reply-To: <206707.rc1054434759@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.rc1054434759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1054708392
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-j1npVKEknq7hpFr/XfST2GNHI5KnEYjZAM0dw4tMsYk=";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    # By default install in $(PREFIX)/share/libretro/assets
> +    # that is not in RetroArch's assets path
> +    "INSTALLDIR=$(PREFIX)/share/retroarch/assets"

The `Makefile` defaults to `$(PREFIX)/share/libretro/assets`: https://github.com/libretro/retroarch-assets/blob/master/Makefile#L2

And yeah, the default path is wrong because RetroArch itself expects it in `$(PREFIX)/share/retroarch/assets`.
