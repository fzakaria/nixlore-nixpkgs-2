From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 15:10:23 +0000
Message-ID: <161815.rc1055561247@nixpkgs.nixlore.dev>
In-Reply-To: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1055561247
X-GitHub-Login: RaitoBezarius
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

IMHO all the legacy options should be kept at least for one release cycle while putting a deprecation warning.
Then, we can all mkRemovedOption all of them after this.
