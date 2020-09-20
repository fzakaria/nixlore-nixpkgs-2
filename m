From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sun, 20 Sep 2020 12:02:42 +0000
Message-ID: <97372.rc491684773@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r492190627@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r492190627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r491684773
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,294 @@
> [...]
> +      }
> +      {
> +        assertion = (cfg.leaderElection.pg.advisoryLockId != null || cfg.leaderElection.pg.advisoryLockPrometheusTimeout != null) -> (cfg.leaderElection.pg.advisoryLockId != null && cfg.leaderElection.pg.advisoryLockPrometheusTimeout != null);
> +        message = "Both \"services.timescale-prometheus.leaderElection.pg.advisoryLockId\"\n\ \ \ and \"services.timescale-prometheus.leaderElection.pg.advisoryLockPrometheusTimeout\" must be set!";
> +      }
> +      {
> +        assertion = (cfg.leaderElection.rest == true) -> (cfg.leaderElection.pg.advisoryLockId == null && cfg.leaderElection.pg.advisoryLockPrometheusTimeout == null);
> +        message = "When \"services.timescale-prometheus.leaderElection.rest\" is set, following must *NOT* be set:\n\ \ \ \ \ - \"services.timescale-prometheus.leaderElection.pg.advisoryLockId\"\n\ \ \ \ \ - \"services.timescale-prometheus.leaderElection.pg.advisoryLockPrometheusTimeout\"";

What's with the `\` characters?
