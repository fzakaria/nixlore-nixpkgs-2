From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 11:48:54 +0000
Message-ID: <249211.rc1295775453@nixpkgs.nixlore.dev>
In-Reply-To: <249211.rc1295762280@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.rc1295762280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295775453
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -53,6 +110,57 @@ in
> [...]
> +          if test -e "$STATE_DIRECTORY/.first_startup"; then
> +            ${getExe pkgs.influxdb2-cli} setup \
> +              --configs-path /dev/null \
> +              --org ${escapeShellArg initCfg.organization} \
> +              --bucket ${escapeShellArg initCfg.bucket} \
> +              --username ${escapeShellArg initCfg.username} \
> +              --password "$(< ${escapeShellArg initCfg.passwordFile})" \
> +              --token "$(< ${escapeShellArg initCfg.tokenFile})" \

Good point, either we can make it non optional or skip specifying it when it is null. The problem with the latter is that full provisioning requires this token to be known, so maybe making it mandatory is the right call. What are your thoughts?
