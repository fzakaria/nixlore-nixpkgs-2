From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 03 Aug 2023 13:49:20 +0000
Message-ID: <242365.rc1283235585@nixpkgs.nixlore.dev>
In-Reply-To: <242365.rc1283231226@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.rc1283231226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1283235585
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
> @@ -0,0 +1,60 @@
> [...]
> +    serviceConfig = {
> +      DynamicUser = !cfg.runAsLocalSuperUser;
> +      User = mkIf cfg.runAsLocalSuperUser (mkForce config.services.mysql.user);
> +      LoadCredential = mkIf (cfg.configFile != null) (mkForce ("config:" + cfg.configFile));
> +      ExecStart = concatStringsSep " " [
> +        "${pkgs.prometheus-mysqld-exporter}/bin/mysqld_exporter"
> +        "--web.listen-address=${cfg.listenAddress}:${toString cfg.port}"
> +        "--web.telemetry-path=${cfg.telemetry}"

The test can then be [added to the package](https://github.com/NixOS/nixpkgs/blob/939ba40498564c0bd6fc54fe43b9181a0c3627b7/pkgs/servers/monitoring/prometheus/node-exporter.nix#L37) for ofborg to pick it up.
