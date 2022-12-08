From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 17:04:29 +0000
Message-ID: <205123.rc1043593528@nixpkgs.nixlore.dev>
In-Reply-To: <205123.rc1043225409@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev> <205123.rc1043225409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#discussion_r1043593528
X-GitHub-Login: Frostman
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

It defaults to `/usr/sbin/smartctl`, so, I think it'll not work https://github.com/prometheus-community/smartctl_exporter/blob/61e28093f6d93daefa71cc3c1b5869b4a07b6eda/main.go#L65
