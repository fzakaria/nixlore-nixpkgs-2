From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 11:29:39 +0000
Message-ID: <249211.rc1295756476@nixpkgs.nixlore.dev>
In-Reply-To: <249211.patch.b4d718f14a00@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.patch.b4d718f14a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295756476
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -53,6 +110,57 @@ in
> [...]
> +      in mkIf cfg.provision.enable (
> +        ''
> +          set -euo pipefail
> +          export INFLUX_HOST="http://"${escapeShellArg (cfg.settings.http-bind-address or "localhost:8086")}
> +
> +          # Wait for the influxdb server to come online
> +          count=0
> +          while ! ${getExe pkgs.influxdb2-cli} ping &>/dev/null; do

We can add `influxdb2-cli` to the `PATH` of the service by setting `systemd.services.<name>.path`
