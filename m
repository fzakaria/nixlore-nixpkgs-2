From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Sun, 06 Nov 2022 00:00:35 +0000
Message-ID: <199773.rc1014743757@nixpkgs.nixlore.dev>
In-Reply-To: <199773.rc1014737550@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev> <199773.rc1014737550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#discussion_r1014743757
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
> @@ -4,16 +4,7 @@ with lib;
> [...]
>    cfg = config.services.prometheus.exporters.smartctl;
> -  format = pkgs.formats.yaml {};
> -  configFile = format.generate "smartctl-exporter.yml" {
> -    smartctl_exporter = {
> -      bind_to = "${cfg.listenAddress}:${toString cfg.port}";
> -      url_path = "/metrics";
> -      smartctl_location = "${pkgs.smartmontools}/bin/smartctl";
> -      collect_not_more_than_period = cfg.maxInterval;

That's not an option, that's the content of the config file which I migrated to cli arguments. There is no config file anymore.
