From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:33:29 +0000
Message-ID: <97372.rc486985516@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486985516
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +        type = types.nullOr types.bool;
> +        default = null;
> +        description = ''
> +          Ack before data is written to DB [TS_PROM_ASYNC_ACKS]
> +        '';
> +      };
> +
> +      db-connect-retries = mkOption {

Again, purely a style thing, feel free to ignore 100% and then some but... I think most modules typically use a `database.` prefix for database related options, something like
```
database = {
  connect-retries = mkOption { ... };
  host = mkOption { ... };
  name = mkOption { ... };
};
```

Consistency is always nice.
