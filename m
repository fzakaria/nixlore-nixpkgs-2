From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sat, 12 Sep 2020 12:00:19 +0000
Message-ID: <97372.rc487402531@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486987780@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486987780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487402531
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        default = 10000;
> +        description = ''
> +          maximum number of metric names to cache [TS_PROM_METRICS_CACHE_SIZE] (default 10000)
> +        '';
> +      };
> +
> +      migrate = mkOption {
> +        type = types.str;

You should use `lib.booleanToString`, or whatever the function that converts bools to their textual representation then.
