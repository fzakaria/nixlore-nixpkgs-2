From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Wed, 19 Oct 2022 17:16:10 +0000
Message-ID: <194207.rc999740545@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc999652489@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc999652489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r999740545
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

Yikes, but it also kinda makes sense, because how else would you access `pkgs`. Actually doing your own fixpoint might work, but not with features like pkgsCross.

Anyway, thanks @infinisil for catching this and sorry @Ma27 for making a wrong suggestion.
