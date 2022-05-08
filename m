From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.prometheus.exporters.statsd: init service
Date: Sun, 08 May 2022 20:14:15 +0000
Message-ID: <172084.rc867537055@nixpkgs.nixlore.dev>
In-Reply-To: <172084.patch.3624f0bbf016@nixpkgs.nixlore.dev>
References: <172084@nixpkgs.nixlore.dev> <172084.patch.3624f0bbf016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172084#discussion_r867537055
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/statsd.nix b/nixos/modules/services/monitoring/prometheus/exporters/statsd.nix
> @@ -0,0 +1,19 @@
> [...]
> +{
> +  port = 9102;
> +  serviceOpts = {
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.prometheus-statsd-exporter}/bin/statsd_exporter \
> +          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
> +          ${concatStringsSep " \\\n  " cfg.extraFlags}

I still need to test those.
