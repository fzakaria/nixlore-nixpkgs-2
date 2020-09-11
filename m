From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 19:30:25 +0000
Message-ID: <97372.rc487248291@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486989860@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486989860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487248291
X-GitHub-Login: 0x4A6F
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

cfg.async-acks:
```
error: The option value `systemd.services.timescale-prometheus.environment.TS_PROM_ASYNC_ACKS' in `/home/user/repositories/github.com/0x4A6F/nixpkgs/nixos/modules/services/monitoring/timescale-prometheus.nix' is not of type `null or string or path or package'.
```
toString cfg.async-acks it is
