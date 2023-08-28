From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Mon, 28 Aug 2023 17:57:39 +0000
Message-ID: <250963.rc1307739169@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1307739169
X-GitHub-Login: apfelkuchen6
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

This is now (after #250621) unused.
