From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 03 Aug 2023 13:46:09 +0000
Message-ID: <242365.rc1283231226@nixpkgs.nixlore.dev>
In-Reply-To: <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1283231226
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

```suggestion
        "--web.telemetry-path=${cfg.telemetryPath}"
```

When adding an exporter module I'm very much in favor of also adding a [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/prometheus-exporters.nix), even if it's just a minimal one that confirms that the module evaluates correctly, catching simple mistakes, such as this.
