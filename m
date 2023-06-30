From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 11:51:42 +0000
Message-ID: <228288.rc1247777754@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205919412@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205919412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247777754
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.bigclown-mqtt2influxdb = let
> +      envConfig = cfg.environmentFiles != [];
> +      finalConfig = if envConfig
> +                    then "$RUNTIME_DIRECTORY/mqtt2influxdb.config.yaml"
> +                    else configFile;

Ok
