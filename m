From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Thu, 10 Aug 2023 00:05:19 +0000
Message-ID: <244803.rc1289375266@nixpkgs.nixlore.dev>
In-Reply-To: <244803.patch.6db73f0732e5@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev> <244803.patch.6db73f0732e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#discussion_r1289375266
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,574 @@
> [...]
> +      if isServerPostgresUnix
> +      then ''export DB_URL="socket://${serverCfg.postgres.username}:$(cat ${serverCfg.postgres.passwordFile})@${serverCfg.postgres.host}?dbname=${serverCfg.postgres.database}"''
> +      else "export DB_PASSWORD=$(cat ${serverCfg.postgres.passwordFile})"
> +    )}
> +
> +    ${optionalString serverCfg.typesense.enable ''
> +      export TYPESENSE_API_KEY=$(cat ${serverCfg.typesense.apiKeyFile})
> +    ''}

immich-server looks for `TYPESENSE_API_KEY` even if `TYPESENSE_ENABLE=false`, so when `cfg.server.typesense.enable = false`, immich-server won't start.
