From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Mon, 28 Aug 2023 18:13:45 +0000
Message-ID: <250963.rc1307753529@nixpkgs.nixlore.dev>
In-Reply-To: <250963.rc1307739169@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.rc1307739169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1307753529
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -100,12 +100,41 @@ let
> [...]
> +          key = "${pkg.pname or pkg.name}.${tlType}-${version}-${outputName}";
> +          inherit pkg;
> +        }) (drv.pkgs or (toTLPkgList drv));
> +      pkgListToSets = lib.concatMap tlPkgToSets; in
> +    builtins.genericClosure {
> +      startSet = pkgListToSets pkgList;
> +      operator = { pkg, ... }: pkgListToSets (pkg.tlDeps or []);
> +    });

Ahem, removed.
