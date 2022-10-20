From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Thu, 20 Oct 2022 09:12:18 +0000
Message-ID: <194207.rc1000365215@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc999652489@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc999652489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r1000365215
X-GitHub-Login: infinisil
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

That's as expected. This just demonstrates that `perlPackageOverrides` gets the `pkgs` as an argument and not `pkgs.perlPackages`, since there's only `pkgs.AAAAAASomeThingsFailToEvaluate` and no `pkgs.perlPackages.AAAAAASomeThingsFailToEvaluate`. Don't mind this specific attribute name, it's not related to this issue.
