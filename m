From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:31:48 +0000
Message-ID: <157693.rc796988178@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796988178
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +      after = [ "postgresql.service" ];
> +      requires = [ "postgresql.service" ];
> +      serviceConfig.EnvironmentFile = cfg.secretsFile;
> +      script = ''
> +        echo "Setting password for database '${cfg.dbName}' and user '${cfg.dbUsername}'"
> +        ${pkgs.utillinux}/bin/runuser -u ${config.services.postgresql.superUser} -- \
> +          ${config.services.postgresql.package}/bin/psql \
> +            -c "ALTER ROLE ${cfg.dbUsername} WITH PASSWORD '$PGPASSWORD'"

this will leak the password through `ps`, and allows sql injection through `$PGPASSWORD`. not entirely sure how to escape this properly though.
