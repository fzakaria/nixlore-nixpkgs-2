From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.13.2 -> 1.9.14; libretro: unstable-2021-11-22 -> unstable-2021-12-06
Date: Mon, 06 Dec 2021 20:42:25 +0000
Message-ID: <149114.rc763374436@nixpkgs.nixlore.dev>
In-Reply-To: <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
References: <149114@nixpkgs.nixlore.dev> <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149114#discussion_r763374436
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -811,8 +804,15 @@ in
> [...]
> +    core = "snes9x2005-plus";
> +    src = getCoreSrc "snes9x2005";
> +    description = "Optimized port/rewrite of SNES9x 1.43 to Libretro, with Blargg's APU";
> +    license = "Non-commercial";
> +    makefile = "Makefile";
>      makeFlags = [ "USE_BLARGG_APU=1" ];
> -    postBuild = "mv snes9x2005_plus_libretro${stdenv.hostPlatform.extensions.sharedLibrary} snes9x2005_libretro${stdenv.hostPlatform.extensions.sharedLibrary}";
>    };

`snes9x2005` with `USE_BLARGG_APU` results on `snes9x2005-plus` (that was what we previously called `snes9x2005`). So this just fixes it, and add a proper `snes9x2005` (without the `USE_BLARGG_APU` set).
