From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Wed, 27 Dec 2023 16:33:53 +0000
Message-ID: <242365.rc1437143185@nixpkgs.nixlore.dev>
In-Reply-To: <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1437143185
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
> @@ -0,0 +1,60 @@
> [...]
> +    };
> +  };
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = !cfg.runAsLocalSuperUser;
> +      User = mkIf cfg.runAsLocalSuperUser (mkForce config.services.mysql.user);
> +      LoadCredential = mkIf (cfg.configFile != null) (mkForce ("config:" + cfg.configFile));

Why are these `!= null` conditions here, if `configFile` has `type = types.path` instead of `type = types.nullOr types.path`?
