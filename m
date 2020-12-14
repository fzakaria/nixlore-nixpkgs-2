From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm/nixos: 20.02.5.1 -> 20.11.0.1, fix module
Date: Mon, 14 Dec 2020 21:12:11 +0000
Message-ID: <105369.rc542792636@nixpkgs.nixlore.dev>
In-Reply-To: <105369.rc541269855@nixpkgs.nixlore.dev>
References: <105369@nixpkgs.nixlore.dev> <105369.rc541269855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105369#discussion_r542792636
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

ok, I see what you mean. I changed the type to simple and run the daemon in the foreground, which seems to be the preferred method upstream now.
