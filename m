From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 11:49:52 +0000
Message-ID: <249211.rc1295776427@nixpkgs.nixlore.dev>
In-Reply-To: <249211.rc1295763728@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.rc1295763728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295776427
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -53,6 +110,57 @@ in
> [...]
> +              --token "$(< ${escapeShellArg initCfg.tokenFile})" \
> +              --retention ${escapeShellArg initCfg.retention} \
> +              --force >/dev/null
> +
> +            rm -f "$STATE_DIRECTORY/.first_startup"
> +          fi
> +
> +          export INFLUX_TOKEN=$(< ${escapeShellArg initCfg.tokenFile})

Originally that was part of the full provisioning, just forgot to remove it.
