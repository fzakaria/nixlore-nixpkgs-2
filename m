From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-fronius-exporter: init at 0.10.0
Date: Wed, 07 Jun 2023 18:57:25 +0000
Message-ID: <227865.rc1222037392@nixpkgs.nixlore.dev>
In-Reply-To: <227865.patch.d45c578c09c6@nixpkgs.nixlore.dev>
References: <227865@nixpkgs.nixlore.dev> <227865.patch.d45c578c09c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227865#discussion_r1222037392
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix b/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix
> @@ -0,0 +1,79 @@
> [...]
> +        "BIND_ADDR=${cfg.listenAddress}:${toString cfg.port}"
> +        ## Target URL of Fronius Symo device.
> +        "SYMO__URL=${cfg.symo.url}"
> +      ]
> +        ## Enable/disable scraping of archive data
> +        ++ lib.optional (cfg.symo.enable-archive != null) "SYMO__ENABLE_ARCHIVE=${builtins.toString cfg.symo.enable-archive}"
> +        ## Enable/disable scraping of power flow data
> +        ++ lib.optional (cfg.symo.enable-power-flow != null) "SYMO__ENABLE_POWER_FLOW=${builtins.toString cfg.symo.enable-power-flow}"

This usage of `toString <bool>` will result in `SYMO__ENABLE_ARCHIVE=1` and `SYMO_ENABLE_ARCHIVE=` instead of the (perhaps expected) `...=true`/`...=false` strings. [The example](https://github.com/ccremer/fronius-exporter/blob/58c831bfda33efd26b7df7bdbd2153fe30c6b30e/examples/systemd.env#L8) uses true and false, so it would make sense to test if `1` and the empty string result in the same functionality, or (probably better) just map to `true` and `false` instead.
