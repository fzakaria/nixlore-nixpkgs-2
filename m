From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.13.2 -> 1.9.14; libretro: unstable-2021-11-22 -> unstable-2021-12-06
Date: Mon, 06 Dec 2021 23:00:08 +0000
Message-ID: <149114.rc763473677@nixpkgs.nixlore.dev>
In-Reply-To: <149114.rc763470274@nixpkgs.nixlore.dev>
References: <149114@nixpkgs.nixlore.dev> <149114.rc763470274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149114#discussion_r763473677
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -403,11 +404,7 @@ in
>      description = "Port of FBNeo to libretro";
>      license = "Non-commercial";
>      makefile = "Makefile";
> -    postPatch = ''
> -      sed -i -e 's:-Wall:-Wall -Wno-format-security:g' src/burner/libretro/Makefile
> -    '';
>      preBuild = "cd src/burner/libretro";
> -    makeFlags = [ "USE_EXPERIMENTAL_FLAGS=1" ];

The slow platforms that upstream enable are either a Funkey S or a Classic NES/SNES that should be much slower than any platform we support.
