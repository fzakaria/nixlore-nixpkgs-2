From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm/nixos: 20.02.5.1 -> 20.11.0.1, fix module
Date: Mon, 14 Dec 2020 07:21:46 +0000
Message-ID: <105369.rc542161347@nixpkgs.nixlore.dev>
In-Reply-To: <105369.rc541269855@nixpkgs.nixlore.dev>
References: <105369@nixpkgs.nixlore.dev> <105369.rc541269855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105369#discussion_r542161347
X-GitHub-Login: symphorien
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

I was asking about removing the script and using bare execstart because with the script option the main process of the service is bash and this influences how systemd behaves (see the documentation of Type= in man systemd.service). Type=forking on with script is like Type=simple without because the shell forks to execute commands. But it's not that important either.
