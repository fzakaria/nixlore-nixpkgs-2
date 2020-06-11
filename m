From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Thu, 11 Jun 2020 12:52:45 +0000
Message-ID: <89449.rc438758941@nixpkgs.nixlore.dev>
In-Reply-To: <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev> <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#discussion_r438758941
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/lnd.nix b/nixos/modules/services/monitoring/prometheus/exporters/lnd.nix
> @@ -0,0 +1,45 @@
> [...]
> +        --prometheus.logdir=/var/log/prometheus-lnd-exporter \
> +        --lnd.host=${cfg.lndHost} \
> +        --lnd.tlspath=${cfg.lndTlsPath} \
> +        --lnd.macaroondir=${cfg.lndMacaroonDir} \
> +        ${concatStringsSep " \\\n  " cfg.extraFlags}
> +    '';
> +    serviceConfig.LogsDirectory = "prometheus-lnd-exporter";
> +  };

```suggestion
  serviceOpts.serviceConfig = {
    ExecStart = ''
      ${pkgs.prometheus-lnd-exporter}/bin/lndmon \
        --prometheus.listenaddr=${cfg.listenAddress}:${toString cfg.port} \
        --prometheus.logdir=/var/log/prometheus-lnd-exporter \
        --lnd.host=${cfg.lndHost} \
        --lnd.tlspath=${cfg.lndTlsPath} \
        --lnd.macaroondir=${cfg.lndMacaroonDir} \
        ${concatStringsSep " \\\n  " cfg.extraFlags}
    '';
    LogsDirectory = "prometheus-lnd-exporter";
    ReadOnlyPaths = "${cfg.lndTlsPath} ${lndMacaroonDir}";
  };
```
