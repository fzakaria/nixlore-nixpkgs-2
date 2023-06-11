From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:37:43 +0000
Message-ID: <236382.rc1225910141@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.6d7b6f08604a@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.6d7b6f08604a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225910141
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -317,23 +317,29 @@ in (buildEnv {
> [...]
> +    if [[ -e "$out/bin/mtxrun" ]] && [[ -e "$TEXMFDIST"/scripts/context/lua/mtxrun.lua ]]; then
>        substitute "$TEXMFDIST"/scripts/context/lua/mtxrun.lua mtxrun.lua \
>          --replace 'cache_uuid=osuuid()' 'cache_uuid="e2402e51-133d-4c73-a278-006ea4ed734f"' \
>          --replace 'uuid=osuuid(),' 'uuid="242be807-d17e-4792-8e39-aa93326fc871",'
>        FORCE_SOURCE_DATE=1 TZ= faketime -f '@1980-01-01 00:00:00 x0.001' luatex --luaonly mtxrun.lua --generate
> +
> +      if [[ -e "$out/bin/luametatex" ]]; then
> +        # we intentionally don't use the scripts.lst-mechanism here since we don't want to strip the suffix or wrap the scripts here.

(This should also become unnecessary after the bin container patch.)
