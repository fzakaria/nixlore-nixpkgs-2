From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Mon, 24 Apr 2023 12:05:15 +0000
Message-ID: <227873.rc1175187842@nixpkgs.nixlore.dev>
In-Reply-To: <227873.rc1174640967@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev> <227873.rc1174640967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#discussion_r1175187842
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -298,14 +291,17 @@ in (buildEnv {
> [...]
>    # MkIV uses its own lookup mechanism and we need to initialize
>    # caches for it.
> +  # We use faketime to improve determinism, but the uuid embedded
> +  # in the cache is still not reproducible.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then
> -      mtxrun --generate
> +      FORCE_SOURCE_DATE=1 TZ= faketime -f '@1980-01-01 00:00:00 x0.001' mtxrun --generate

To be safe, we should use different uuid's for each call, so more like
```suggestion
      substitute "$TEXMFDIST"/scripts/context/lua/mtxrun.lua mtxrun.lua --replace 'cache_uuid=osuuid()' 'cache_uuid="e2402e51-133d-4c73-a278-006ea4ed734f"' --replace 'uuid=osuuid(),' 'uuid="242be807-d17e-4792-8e39-aa93326fc871",'
      FORCE_SOURCE_DATE=1 TZ= faketime -f '@1980-01-01 00:00:00 x0.001' mtxrun --generate
```
That seems reasonable.

Maybe we don't need `x0.001` here, it makes the output puzzling (it claims to have finished in `0.005` seconds). I'll check.
