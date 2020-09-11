From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 19:29:06 +0000
Message-ID: <97372.rc487247720@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486985516@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486985516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487247720
X-GitHub-Login: 0x4A6F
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

If I'm going to stray away from original commandline argument mapping, I'd first should get rid of web-listen-address and use listenAddress and listenPort instead.
