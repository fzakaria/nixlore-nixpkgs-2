From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sun, 20 Jun 2021 09:59:59 +0000
Message-ID: <127489.rc654909795@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc654840063@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc654840063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r654909795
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

...and `buildEnv` does not take `passAsFile` as argument. So we *must* use an extra derivation, containing either `hyphens{.lua}.sed` or the actual config files. I am partial to the latter (and `runCommand` does support `passAsFile`, so no issues there). In fact, it even generalises better if we also create `fmtutil.cnf`.
