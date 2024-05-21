From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Tue, 21 May 2024 10:13:59 +0000
Message-ID: <227873.rc1608034751@nixpkgs.nixlore.dev>
In-Reply-To: <227873.patch.01379d9b2f89@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev> <227873.patch.01379d9b2f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#discussion_r1608034751
X-GitHub-Login: martinetd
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

This doesn't matter at all as I assume we just need something constant for reproducibility and the value doesn't matter... but I just saw a build logs fly by and... was there any reason for 19_8_0?  :grin:

(curiosity getting the better of me, I didn't see any comment about it so I thought I'd ask! But a quick grep in the repo has a few others 1980-01-01 so there might actually be a reason...)
