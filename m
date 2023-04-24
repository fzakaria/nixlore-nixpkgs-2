From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Mon, 24 Apr 2023 21:29:55 +0000
Message-ID: <227873.rc1175799729@nixpkgs.nixlore.dev>
In-Reply-To: <227873.rc1174640967@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev> <227873.rc1174640967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#discussion_r1175799729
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

...and we need the `x0.001` as the timestamp seems to be the *end* time so it can change depending on the speed.

@apfelkuchen6 I would be grateful if you could double check that it all works as it seems to do on my machine!
