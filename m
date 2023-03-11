From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 11 Mar 2023 21:01:50 +0000
Message-ID: <218331.rc1133147433@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1127230305@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1127230305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1133147433
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -186,8 +184,19 @@ let
> [...]
> +      # a TeX package is an attribute set { pkgs = [ ... ]; ... } where pkgs is a list of derivations
> +      # the derivations make up the TeX package and optionally (for backward compatibility) its dependencies
> +      tlPkgToSets = { pkgs, ... }: builtins.map (pkg: {
> +          key = "${pkg.pname}.${pkg.tlType or ""}-${pkg.version}-${pkg.outputName or "notDrv"}";
> +          inherit pkg;
> +        }) pkgs;
> +      pkgListToSets = lib.concatMap tlPkgToSets; in
> +    builtins.genericClosure {

Correct, we don't, provided we also add `hasFormats`, `hasHyphens` only to the "run" variant of each package. Incidentally, this is the correct thing to do, otherwise importing the docs without the texmf files (if you ever want to do that!) would make `texlive.combine` think that certain formats must be generated, causing the build to fail.
