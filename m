From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:43:31 +0000
Message-ID: <97372.rc486990092@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486990092
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        TS_PROM_MIGRATE = "${toString cfg.migrate}";
> +        TS_PROM_SCHEDULED_ELECTION_INTERVAL = "${toString cfg.scheduled-election-interval}";
> +        TS_PROM_TPUT_REPORT = "${toString cfg.tput-report}";
> +        TS_PROM_WEB_LISTEN_ADDRESS = "${toString cfg.web-listen-address}";
> +        TS_PROM_WEB_TELEMETRY_PATH = "${toString cfg.web-telemetry-path}";
> +      };
> +
> +      script = "

Why not just use `serviceConfig.ExecStart`?
