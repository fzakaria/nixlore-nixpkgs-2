From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 22:57:00 +0000
Message-ID: <227803.rc1193049086@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1193048656@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1193048656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1193049086
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -189,9 +189,16 @@ let
> [...]
>        ( ''
>            mkdir "$out"
> -          tar -xf "$src" \
> -          --strip-components="$stripPrefix" \
> -          -C "$out" --anchored --exclude=tlpkg --keep-old-files
> +          if [[ "$tlType"  == "tlpkg" ]]; then
> +            tar -xf "$src" \
> +              --strip-components=1 \

The packages containing the `tlpkg/` folder are always the ones with `$stripPrefix == 1`, because they contain `texmf-dist/` and `tlpkg/`. At any rate, here we need to strip `tlpkg/`.
