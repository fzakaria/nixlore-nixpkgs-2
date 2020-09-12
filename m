From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sat, 12 Sep 2020 12:02:32 +0000
Message-ID: <97372.rc487402684@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486989860@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486989860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487402684
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +    systemd.services.timescale-prometheus = {
> +      description = "An open-source analytical platform for Prometheus metrics";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];
> +      after = [ "postgresql.service" ];
> +
> +      environment = {
> +        TS_PROM_ASYNC_ACKS = "${toString cfg.async-acks}";

Now I know. Thanks.
