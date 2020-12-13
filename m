From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm/nixos: 20.02.5.1 -> 20.11.0.1, fix module
Date: Sun, 13 Dec 2020 11:56:05 +0000
Message-ID: <105369.rc541910097@nixpkgs.nixlore.dev>
In-Reply-To: <105369.rc541269855@nixpkgs.nixlore.dev>
References: <105369@nixpkgs.nixlore.dev> <105369.rc541269855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105369#discussion_r541910097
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

@symphorien Just to clarify: I initially tried with environment.SLURM_CONF but changed it to this solution so that i can use $RUNTIME_DIRECTORY in a consistent way. Directly writing `/run/slurmdbd` requires the assumption that systemd will put in under `/run`, which does not look like a clean solution to me.
