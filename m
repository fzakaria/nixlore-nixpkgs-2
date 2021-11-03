From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Wed, 03 Nov 2021 14:40:16 +0000
Message-ID: <143147.rc742009247@nixpkgs.nixlore.dev>
In-Reply-To: <143147.rc741939856@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.rc741939856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r742009247
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -928,23 +975,67 @@ in {
> [...]
>           ${lib.getBin pkgs.envsubst}/bin/envsubst -o "/run/prometheus/prometheus-substituted.yaml" \
>                                                    -i "${prometheusYml}"
>        '';
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/prometheus" +
>            optionalString (length cmdlineArgs != 0) (" \\\n  " +
>              concatStringsSep " \\\n  " cmdlineArgs);
> +        ExecReload = mkIf cfg.enableReload "+${reload}/bin/reload-prometheus";

The problem is that when the `prometheus` service has `reloadIfChanged=true` it will reload on *all* changes. That would be fine if you only change the config file but if you upgrade the prometheus package it would also just reload instead of the needed restart. That's why I need a separate service.
