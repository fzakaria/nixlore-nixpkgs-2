From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Wed, 08 Mar 2023 11:32:34 +0000
Message-ID: <119362.rc1129293178@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1125703182@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1125703182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1129293178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -38,16 +38,44 @@ let
> [...]
> +    nativeBuildInputs = [ perl bin.core.out ];
> +
> +    postBuild = # generate ls-R database
> +    ''
> +      perl -I "${bin.core.out}/share/texmf-dist/scripts/texlive" \
> +        -- "$out/scripts/texlive/mktexlsr.pl" --sort "$out"
> +    '';
> +  }).overrideAttrs (_: { allowSubstitutes = true; });

or better we accept the standard ones mkDerivation does and that make sense, too. extraArgs is usually only an escape hatch.
