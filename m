From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:53:58 +0000
Message-ID: <119362.rc1090081188@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090059668@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090059668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090081188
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

I suppose I'd prefer to leave the `bin` folder responsibility to the derivation that also does the shebangs and the wrapping. At least for now, because I have something else in mind for the script (in short: why not generate & patch the `bin` link right when creating the package, with the appropriate care not to destroy the fixed outputs and so on – and combine does wrapping only).
