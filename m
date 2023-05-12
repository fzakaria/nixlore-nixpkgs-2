From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Fri, 12 May 2023 01:40:41 +0000
Message-ID: <194207.rc1191828899@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc999652489@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc999652489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r1191828899
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -131,10 +131,26 @@ let
> [...]
> +      '';
> +    };
> +
> +    perlPackageOverrides = mkOption {
> +      default = const {};
> +      type = types.overrideFnType;
> +      description = lib.mdDoc ''
> +        A function that takes the final set of Perl packages and returns an attribute set of packages to add or change.

> In addition, the `perlPackageOverrides` is super weird, in that it doesn't even take the perl packages as an argument, but rather the main `pkgs` package set!

It's funny. In a discussion today the inverse came up. Without a way to reference `pkgs`, mere two-function overlays are not good enough for distributing additions/changes to language-specific package sets, because those inevitably tend to need some things from `pkgs`... but which one?
So without a `pkgs` parameter it's not suitable for distributed use, and without a `prev` or `self`, it's not an overlay.
We need both! ... or do we? `self` is actually available in `pkgs`.
But yes, we do, because the location may be ambiguous. Is it `haskellPackages` or `haskell.packages.ghc943`?
