From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sun, 01 Oct 2023 12:57:49 +0000
Message-ID: <250805.rc1342132688@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1342132688
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -1,55 +1,111 @@
> [...]
> -      startSet = pkgListToSets pkgList;
> -      operator = { pkg, ... }: pkgListToSets (pkg.tlDeps or []);
> +  pkgList = rec {
> +    # resolve dependencies of the packages that affect the runtime
> +    all =
> +      let
> +        # order of packages is irrelevant
> +        packages = builtins.sort (a: b: a.pname < b.pname) (requiredTeXPackages tl);

While adding upgrade examples to the documentation, I realised that dropping support for old style `passthru.pkgs` packages is too harsh. People should be allowed to upgrade piecemeal.

Solution: add a preprocessing step to `requiredTeXPackages tl` that checks if the `.pkgs` attribute is a list of packages with `.tlType`, and if so, convert them in the same way as in `combine-wrapper.nix`. Seems reliable enough.
