From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Wed, 19 Jul 2023 07:38:34 +0000
Message-ID: <228288.rc1267667468@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1253760524@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1253760524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1267667468
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +      wants = mkIf config.services.mosquitto.enable ["mosquitto.service"];
> +      serviceConfig = {
> +        EnvironmentFile = cfg.environmentFiles;
> +        ExecStartPre = lib.optional envConfig
> +          (pkgs.writeShellScript "pre-start" ''
> +            umask 077
> +            ${pkgs.envsubst}/bin/envsubst -i "${configFile}" -o "${finalConfig}"
> +          '');

Ups.. sorry. It is addressed now.
