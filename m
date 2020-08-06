From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-sql-exporter: init at 0.3.0
Date: Thu, 06 Aug 2020 16:29:46 +0000
Message-ID: <94673.rc466536458@nixpkgs.nixlore.dev>
In-Reply-To: <94673.rc466017143@nixpkgs.nixlore.dev>
References: <94673@nixpkgs.nixlore.dev> <94673.rc466017143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94673#discussion_r466536458
X-GitHub-Login: justinas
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

Sorry if I was unclear. I meant that 

> override a single config value without replacing the entire configFile

is something that makes sense with something like a `bind` or `dovecot2` exporter where it works out of the box because you can just have a default config that points to `localhost` or something. But with sql_exporter there is no reasonable default where you could just say `enable = true;` and have it working - it does not make sense to define (*override*) just one option like DB connection string, as you also need to define queries, data points columns, labels, etc. for it to meaningfully function at all.

But anyway, that was just a side note. I should get around to making proper, typed options for this module in the coming days.
