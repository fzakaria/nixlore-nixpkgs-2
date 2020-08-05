From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-sql-exporter: init at 0.3.0
Date: Wed, 05 Aug 2020 21:33:59 +0000
Message-ID: <94673.rc466017143@nixpkgs.nixlore.dev>
In-Reply-To: <94673.patch.d447c2413cba@nixpkgs.nixlore.dev>
References: <94673@nixpkgs.nixlore.dev> <94673.patch.d447c2413cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94673#discussion_r466017143
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sql.nix b/nixos/modules/services/monitoring/prometheus/exporters/sql.nix
> @@ -0,0 +1,28 @@
> +{ config, lib, pkgs, options }:
> +with lib;
> +let
> +  cfg = config.services.prometheus.exporters.sql;
> +in
> +{
> +  extraOpts = {
> +    configFile = lib.mkOption {

I think it would be more viable to provide a `settings`-option (as described in [RFC#42](https://github.com/nixos/rfcs/pull/42)). In the end you can generate a YAML from this using `builtins.toJSON`.

Also, with this approach it would be possible to override a single config value without replacing the entire `configFile`.
