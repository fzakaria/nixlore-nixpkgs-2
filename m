From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 12:03:44 +0000
Message-ID: <228288.rc1247787345@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205919779@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205919779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247787345
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +          default = null;
> +          description = mdDoc "Key file for MQTT";
> +        };
> +      };
> +      influxdb = {
> +        host = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";

It doesn't seem to be an option if I look at https://github.com/hardwario/bch-mqtt2influxdb/blob/master/mqtt2influxdb/mqtt2influxdb.py#L31 and https://influxdb-python.readthedocs.io/en/latest/api-documentation.html#influxdb.InfluxDBClient. The host is required and needs to be a hostname.
