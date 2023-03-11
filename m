From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sat, 11 Mar 2023 21:10:59 +0000
Message-ID: <119362.rc1133148400@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090059668@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090059668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1133148400
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -224,25 +242,26 @@ in (buildEnv {
> [...]
>      source '${bin.core.out}/share/texmf-dist/scripts/texlive/scripts.lst'
>      for s in $texmf_scripts; do
> -      [[ -x "$out/share/texmf/scripts/$s" ]] || continue
> +      [[ -x "$TEXMFDIST/scripts/$s" ]] || continue
>        tName="$(basename $s | sed 's/\.[a-z]\+$//')" # remove extension
>        [[ ! -e "$out/bin/$tName" ]] || continue
> -      ln -sv "$(realpath $out/share/texmf/scripts/$s)" "$out/bin/$tName" # wrapped below
> +      ln -sv "$(realpath "$TEXMFDIST/scripts/$s")" "$out/bin/$tName" # wrapped below

Note for the future: generate `bin` script links early on. Best scenario, generate the `patchSheBangs`'d scripts right when building the package itself, so that `texlive.combine` is only in charge of the wrappers.
