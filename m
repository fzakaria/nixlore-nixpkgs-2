From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 11:00:36 +0000
Message-ID: <205123.rc1043225409@nixpkgs.nixlore.dev>
In-Reply-To: <205123.patch.fdcc9e8202c9@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev> <205123.patch.fdcc9e8202c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#discussion_r1043225409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
> @@ -60,7 +51,7 @@ in {
>          ]
>        );
>        ExecStart = ''
> -        ${pkgs.prometheus-smartctl-exporter}/bin/smartctl_exporter -config ${configFile}
> +        ${pkgs.prometheus-smartctl-exporter}/bin/smartctl_exporter --web.listen-address="${cfg.listenAddress}:${toString cfg.port}" --smartctl.path="${pkgs.smartmontools}/bin/smartctl" --smartctl.interval="${cfg.maxInterval}" ${deviceArgs}

We could probably shorten this by using `systemd.services.<name>.path`, if possible.
