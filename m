From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: init
Date: Sun, 08 Aug 2021 14:29:26 +0000
Message-ID: <131545.rc684783617@nixpkgs.nixlore.dev>
In-Reply-To: <131545.rc684781645@nixpkgs.nixlore.dev>
References: <131545@nixpkgs.nixlore.dev> <131545.rc684781645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131545#discussion_r684783617
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -0,0 +1,52 @@
> [...]
> +      assertion = !(builtins.hasAttr "bolt-path" cfg.settings) && !(builtins.hasAttr "engine-path" cfg.settings);
> +      message = "services.influxdb2.config: bolt-path and engine-path should not be set as they are managed by systemd";
> +    }];
> +    systemd.services.influxdb2 = {
> +      description = "InfluxDB is an open-source, distributed, time series database";
> +      documentation = [ "https://docs.influxdata.com/influxdb/" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

The upstream service is after `network-online.target`, `network.target` should be sufficient either.
