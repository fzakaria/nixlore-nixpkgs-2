From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:39:42 +0000
Message-ID: <157693.rc796995670@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796995670
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +        # Blindly copy the whole project here.
> +        chmod -R +w ${cfg.dataDir}/
> +        rm -rf ${cfg.dataDir}/public/assets/*
> +        rm -rf ${cfg.dataDir}/tmp/*
> +        rm -rf ${cfg.dataDir}/log/*
> +        cp -r --no-preserve=owner ${cfg.package}/* ${cfg.dataDir}
> +        chmod -R +w ${cfg.dataDir}
> +        export DATABASE_URL="postgresql://${cfg.dbUsername}:$PGPASSWORD@localhost:${toString(config.services.postgresql.port)}/${cfg.dbName}";

since this is used multiple times it might make sense to move it out. also another instance of special character problems in PGPASSWORD.
