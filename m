From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 12:31:21 +0000
Message-ID: <249211.rc1295824206@nixpkgs.nixlore.dev>
In-Reply-To: <249211.rc1295822129@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.rc1295822129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295824206
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -52,7 +107,59 @@ in
> [...]
> +          if test -e "$STATE_DIRECTORY/.first_startup"; then
> +            influx setup \
> +              --configs-path /dev/null \
> +              --org ${escapeShellArg initCfg.organization} \
> +              --bucket ${escapeShellArg initCfg.bucket} \
> +              --username ${escapeShellArg initCfg.username} \
> +              --password "$(< ${escapeShellArg initCfg.passwordFile})" \
> +              --token "$(< "$CREDENTIALS_DIRECTORY/admin-token")" \

Obviously, whoops.
