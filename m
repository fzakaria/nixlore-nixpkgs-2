From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Wed, 19 Oct 2022 15:51:58 +0000
Message-ID: <194207.rc999652489@nixpkgs.nixlore.dev>
In-Reply-To: <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r999652489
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

In addition, the `perlPackageOverrides` is super weird, in that it doesn't even take the perl packages as an argument, but rather the main `pkgs` package set!
```
❯ nix-instantiate '<nixpkgs>' --arg config '{ perlPackageOverrides = pkgs: builtins.trace (builtins.head (builtins.attrNames pkgs)) {}; }' -A perlPackages.FileFinder
trace: AAAAAASomeThingsFailToEvaluate
trace: AAAAAASomeThingsFailToEvaluate
trace: AAAAAASomeThingsFailToEvaluate
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/sf3bji32b4xw77xjh7w452pj15jq8gh6-perl5.34.1-File-Finder-0.53.drv
```
(this shows that the first attribute in the passed `pkgs` is `pkgs.AAAAAASomeThingsFailToEvaluate`)
