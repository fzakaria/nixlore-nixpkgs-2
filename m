From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sun, 20 Jun 2021 09:37:26 +0000
Message-ID: <127489.rc654907234@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc654840063@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc654840063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r654907234
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -122,22 +122,21 @@ in (buildEnv {
> [...]
>      (
>        cd ./share/texmf/tex/generic/config/
>        for fname in language.dat language.def; do
>          [ -e $fname ] || continue;
>          cnfOrig="$(realpath ./$fname)"
>          rm ./$fname
> -        cat "$cnfOrig" | sed -n -f '${script}' > ./$fname
> +        cat "$cnfOrig" | sed -n ${sedExprs} > ./$fname

I have got an idea. Why don't we make the output files `language.{dat,def,def.lua}` into their own derivation and we pass them to `buildEnv` together with `pkgList.nonbin`? ~It sounds cleaner.~ Ugh, we would also need to set high priority to prevent the conflict with `kpathsea`. So not *that* cleaner.
