From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm/nixos: 20.02.5.1 -> 20.11.0.1, fix module
Date: Mon, 14 Dec 2020 22:00:02 +0000
Message-ID: <105369.rc542844060@nixpkgs.nixlore.dev>
In-Reply-To: <105369.patch.5df0cf7461d0@nixpkgs.nixlore.dev>
References: <105369@nixpkgs.nixlore.dev> <105369.patch.5df0cf7461d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105369#discussion_r542844060
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -386,23 +383,34 @@ in
> [...]
> +          echo "StoragePass=$(cat ${cfg.dbdserver.storagePassFile})" \
> +            >> ${configPath}
> +        ''}
> +      '';
> +
> +      script = ''
> +        export SLURM_CONF=${configPath}
> +        ${cfg.package}/bin/slurmdbd -D

```suggestion
        exec ${cfg.package}/bin/slurmdbd -D
```
