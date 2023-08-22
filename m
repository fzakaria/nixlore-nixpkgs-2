From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 22 Aug 2023 18:25:39 +0000
Message-ID: <250805.rc1302030720@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1302030720
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -9,289 +9,11 @@ args@{
> [...]
> -  # link TEXMFDIST in $out/share for backward compatibility
> -  ''
> -    ln -s "$TEXMFDIST" "$out"/share/texmf
> -  ''
> -  ;
> -}).overrideAttrs (_: { allowSubstitutes = true; })
> +  combined = combinePkgs (lib.attrValues pkgSet);
> +  all = lib.filter pkgFilter combined ++ lib.filter (pkg: pkg.tlType == "tlpkg") combined;

I figured that the only realistic way to preserve `texlive.combine` to the letter is to keep its dependency resolution and filtering here, rather than trying to emulate it in `texlive.buildEnv`. Since `texlive.combine` should be deprecated after stabilizing `texlive.buildEnv`, I think it's the most maintainable way to go.
