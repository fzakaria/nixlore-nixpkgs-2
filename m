From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 23 Oct 2022 11:19:50 +0000
Message-ID: <191768.rc1002692992@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996046467@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996046467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1002692992
X-GitHub-Login: Ma27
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

Unfortunate, but not actionable in this PR then.
