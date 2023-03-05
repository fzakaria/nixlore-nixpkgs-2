From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 05 Mar 2023 21:16:02 +0000
Message-ID: <119362.rc1125735690@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1125703182@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1125703182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1125735690
X-GitHub-Login: xworld21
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

That would be great. Right now `buildEnv` only accepts a fixed list of attributes. We could add e.g. `extraArgs` to `buildEnv`?
