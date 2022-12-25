From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 14:58:55 +0000
Message-ID: <161815.rc1056964778@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1055561247@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1055561247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1056964778
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -136,62 +161,8 @@ in
> [...]
>          defaultText = literalExpression "pkgs.slurm";
> -        example = literalExpression "pkgs.slurm-full";
> -        description = ''
> -          The package to use for slurm binaries.
> -        '';
> -      };
> -
> -      controlMachine = mkOption {

I would prefer to make a hard change here for the following reason. It may lead to confusion when both, legacy and `settings` are used. Which one should be used if it affects one an the same setting? It would make the module more messy trying to handle both. The conversion of a config file should be rather straight forward. 

We could use `mkRenamedOptionModule` where applicable and `mkRemovedOption` for the rest?
EDIT: I added this version now to the module to ease the transition.
