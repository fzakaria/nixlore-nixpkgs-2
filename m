From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:48:32 +0000
Message-ID: <119362.rc1090079616@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090059059@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090059059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090079616
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -132,18 +139,30 @@ in (buildEnv {
> [...]
> +        + "s/^#! #! /#! /;\n"
>        );
>    in ''
> -    for fname in "$out"/share/texmf/tex/generic/config/language.{dat,def}; do
> -      [[ -e "$fname" ]] && sed -E -n -f '${script}' -i "$fname"
> +    mkdir -p "$TEXMFSYSVAR/tex/generic/config"
> +    for fname in tex/generic/config/language.{dat,def}; do
> +      [[ -e "$TEXMFDIST/$fname" ]] && sed -E -n -f '${script}' "$TEXMFDIST/$fname" > "$TEXMFSYSVAR/$fname"

Again, Kpathsea will look up both `TEXMFSYSVAR` and `TEXMFDIST`, so we shouldn't worry about missed files.
