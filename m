From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: init
Date: Sun, 08 Aug 2021 14:13:41 +0000
Message-ID: <131545.rc684781542@nixpkgs.nixlore.dev>
In-Reply-To: <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
References: <131545@nixpkgs.nixlore.dev> <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131545#discussion_r684781542
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = !(builtins.hasAttr "bolt-path" cfg.settings) && !(builtins.hasAttr "engine-path" cfg.settings);
> +      message = "services.influxdb2.config: bolt-path and engine-path should not be set as they are managed by systemd";
> +    }];
> +    systemd.services.influxdb2 = {

Can you comment on the differences between your service and the [upstream](https://github.com/influxdata/influxdb/blob/master/scripts/influxdb.service) service? I'm noticing upstream uses `Type=forking`.
