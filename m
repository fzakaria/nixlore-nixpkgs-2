From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 03 Aug 2023 18:51:57 +0000
Message-ID: <242365.rc1283595220@nixpkgs.nixlore.dev>
In-Reply-To: <242365.rc1283231226@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.rc1283231226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1283595220
X-GitHub-Login: h7x4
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

> "--web.telemetry-path=${cfg.telemetry}"

Ouch, I should've tested the actual file and not just *my version of it™*.

Thanks, I'll create a test. Marking as draft in the meanwhile.
