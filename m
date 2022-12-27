From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Tue, 27 Dec 2022 18:14:17 +0000
Message-ID: <161815.rc1057834268@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1056997967@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1056997967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1057834268
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -75,27 +76,45 @@ in
> [...]
> -          description = lib.mdDoc ''
> -            Database user name.
> -          '';
> -        };
> +        example = literalExpression ''
> +          settings = {
> +            SlurmctldHost = "control";
> +            nodeName = {

The advantages that I see is that you can now (1) access the parameters for a node or a partition directly and use them in another place in your config (e.g. for CPUs or memory). (2) The attributes can be merged, when they are defined in separate locations. This is otherwise only possible if you define `nodeName`, `partitionName` separately (now also `nodeSet` exists).  (3) It makes the module easier to maintain and can automatically handle new features without the need to modify the module.

It may look over engineered at first glance, but I think it is more consistent to go all the way here.
