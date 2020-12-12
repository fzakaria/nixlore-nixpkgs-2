From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm/nixos: 20.02.5.1 -> 20.11.0.1, fix module
Date: Sat, 12 Dec 2020 00:25:44 +0000
Message-ID: <105369.rc541451831@nixpkgs.nixlore.dev>
In-Reply-To: <105369.rc541269855@nixpkgs.nixlore.dev>
References: <105369@nixpkgs.nixlore.dev> <105369.rc541269855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105369#discussion_r541451831
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -386,23 +383,34 @@ in
> [...]
> +        export SLURM_CONF=${configPath}
> +        ${cfg.package}/bin/slurmdbd
> +      '';
>  
>        serviceConfig = {
> +        RuntimeDirectory = "slurmdbd";
>          Type = "forking";
> -        ExecStart = "${cfg.package}/bin/slurmdbd";

The problem with `environment.SLURM_CONF is that $RUNTIME_DIRECTORY is not substituted but handed over verbatim.
