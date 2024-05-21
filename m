From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Tue, 21 May 2024 12:38:01 +0000
Message-ID: <227873.rc1608254859@nixpkgs.nixlore.dev>
In-Reply-To: <227873.rc1608034751@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev> <227873.rc1608034751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#discussion_r1608254859
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -298,14 +292,20 @@ in (buildEnv {
> [...]
> +  # with some random but constant values.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then
> -      mtxrun --generate
> +      substitute "$TEXMFDIST"/scripts/context/lua/mtxrun.lua mtxrun.lua \
> +        --replace 'cache_uuid=osuuid()' 'cache_uuid="e2402e51-133d-4c73-a278-006ea4ed734f"' \
> +        --replace 'uuid=osuuid(),' 'uuid="242be807-d17e-4792-8e39-aa93326fc871",'
> +      FORCE_SOURCE_DATE=1 TZ= faketime -f '@1980-01-01 00:00:00 x0.001' luatex --luaonly mtxrun.lua --generate

1980-01-01 is the lowest date representable as 'MS-DOS date', which notably is used in the ZIP file format date fields.

http://justsolve.archiveteam.org/wiki/MS-DOS_date/time
