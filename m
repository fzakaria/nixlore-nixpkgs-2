From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.defaultPkgConfigPackages: Test `meta.pkgConfigModules`
Date: Sun, 16 Feb 2025 22:17:52 +0000
Message-ID: <215198.rc1957427636@nixpkgs.nixlore.dev>
In-Reply-To: <215198.patch.a69ac59a3b55@nixpkgs.nixlore.dev>
References: <215198@nixpkgs.nixlore.dev> <215198.patch.a69ac59a3b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215198#discussion_r1957427636
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
> @@ -44,14 +44,28 @@ let
> [...]
> -        moduleNames = [ moduleName ];
> -        package = pkg;
> -      };
> +
> +      # TODO make hard requirement instead of warning.
> +      assert lib.warnIf (!lib.elem moduleName pkg.meta.pkgConfigModules or [ ])
> +        "pkg-config module `${escapeNixIdentifier moduleName}` is not listed in the `meta.pkgConfigModules` of the package it is mapped to."
> +        true;

`seq` conveys intent a bit better IMO.
`assert false;`  has bad UX on hydra fwiw.
