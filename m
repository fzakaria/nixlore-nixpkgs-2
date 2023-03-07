From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Tue, 07 Mar 2023 01:05:49 +0000
Message-ID: <218331.rc1127230305@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.240cc5994224@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.240cc5994224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1127230305
X-GitHub-Login: veprbl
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

If keys are unique after this, do we still need https://github.com/NixOS/nixpkgs/blob/2dfe04b2d2373d552d782ac677b9348fd3bf66e4/pkgs/tools/typesetting/tex/texlive/combine.nix#L36 ?
