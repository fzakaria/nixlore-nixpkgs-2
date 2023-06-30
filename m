From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 11:53:53 +0000
Message-ID: <228288.rc1247779612@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205919686@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205919686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247779612
X-GitHub-Login: Cynerd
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

It can't be because the program needs to have password in configuration file. The approach suggested in comment is to use `environmentFiles` and replace it in runtime. I do not know how to do the same with password in file without copying that file unencrypted to nix store.
