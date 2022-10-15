From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 16:57:31 +0000
Message-ID: <191768.rc996330005@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996046467@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996046467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996330005
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,390 +268,945 @@ in {
> [...]
> -      secretKeyFile = mkOption {
> -        description = lib.mdDoc "Secret key used for signing.";
> -        default = null;
> -        type = types.nullOr types.path;
> +          options.path = mkOption {
> +            description = lib.mdDoc ''
> +              Path to YAML datasource configuration. Can't be used with
> +              `services.grafana.provision.datasources.settings` simultaneously.

I don't think that's right.
I tried using that approach to link options, but CI just dies. You can check the logs here: https://github.com/NixOS/nixpkgs/actions/runs/3256400925/jobs/5346825292
