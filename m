From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sat, 23 Sep 2023 19:55:03 +0000
Message-ID: <250805.rc1335060563@nixpkgs.nixlore.dev>
In-Reply-To: <250805.rc1302030720@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.rc1302030720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1335060563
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

Old dependency resolution moved to `combine-wrapper.nix`.
