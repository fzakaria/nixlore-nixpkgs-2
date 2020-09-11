From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 19:27:25 +0000
Message-ID: <97372.rc487247026@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486987780@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486987780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487247026
X-GitHub-Login: 0x4A6F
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

- with types.bool:
```
timescale-prometheus-start[877]: Fatal error: cannot parse flags  Invalid option for migrate: 1. Valid options are [true, false, only]
```
Migrating to types.enum instead.
