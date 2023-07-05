From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Wed, 05 Jul 2023 23:46:46 +0000
Message-ID: <228288.rc1253760769@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205919686@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205919686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1253760769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +          description = mdDoc "Name of the InfluxDB database.";
> +        };
> +        username = mkOption {
> +          type = with types; nullOr str;
> +          default = null;
> +          description = mdDoc "Username for InfluxDB login.";
> +        };
> +        password = mkOption {

They would need to be substituted before the service is starting.
