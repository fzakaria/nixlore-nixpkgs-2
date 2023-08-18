From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 09:31:37 +0000
Message-ID: <249502.rc1298234108@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1297886342@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1297886342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1298234108
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -76,17 +191,783 @@ in
> [...]
> +                readOnly = true;
> +                type = types.str;
> +                default = ''
> +                  if id=$(
> +                    influx bucket list --json --org ${escapeShellArg config.org} --name ${escapeShellArg config.name} 2>/dev/null \
> +                      | jq -r ".[0].id"
> +                  ); then
> +                    influx bucket delete --id "$id" >/dev/null

Interesting, the cli is a little inconsistent at times unfortunately. Would you prefer to deviate from the usual schema in this instance?
