From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nginx-exporter: not a boolean option
Date: Sat, 27 Nov 2021 23:30:16 +0000
Message-ID: <146647.rc757821554@nixpkgs.nixlore.dev>
In-Reply-To: <146647.rc754316046@nixpkgs.nixlore.dev>
References: <146647@nixpkgs.nixlore.dev> <146647.rc754316046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146647#discussion_r757821554
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
> @@ -47,10 +47,10 @@ in
> [...]
>          ${pkgs.prometheus-nginx-exporter}/bin/nginx-prometheus-exporter \
>            --nginx.scrape-uri '${cfg.scrapeUri}' \
> -          --nginx.ssl-verify ${boolToString cfg.sslVerify} \
> +          ${if cfg.sslVerify then "--nginx.ssl-verify" else ""} \
>            --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
>            --web.telemetry-path ${cfg.telemetryPath} \
> -          --prometheus.const-labels ${concatStringsSep "," cfg.constLabels} \
> +          ${if cfg.constLabels == [] then "" else "--prometheus.const-labels " (concatStringsSep "," cfg.constLabels)} \

Both the change itself and the suggestion don't evaluate.

First of all, `"--prometheus.const-labels " (concatStringsSep ...` is missing a `+` (otherwise Nix interprets `--prometheus.const-labels` as function) and the condition after the `optionalString` is missing some brackets.
