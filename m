From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:32:17 +0000
Message-ID: <157693.rc796988632@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796988632
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +      requires = [ "postgresql.service" ];
> +      serviceConfig.EnvironmentFile = cfg.secretsFile;
> +      script = ''
> +        echo "Setting password for database '${cfg.dbName}' and user '${cfg.dbUsername}'"
> +        ${pkgs.utillinux}/bin/runuser -u ${config.services.postgresql.superUser} -- \
> +          ${config.services.postgresql.package}/bin/psql \
> +            -c "ALTER ROLE ${cfg.dbUsername} WITH PASSWORD '$PGPASSWORD'"
> +        mkdir -p ${cfg.dataDir}

systemd will do that automatically is part of `zammad.service` setup since `StateDirectory` is set
