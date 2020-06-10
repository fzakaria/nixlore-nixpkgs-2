From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Wed, 10 Jun 2020 20:04:48 +0000
Message-ID: <89267.rc438377625@nixpkgs.nixlore.dev>
In-Reply-To: <89267.patch.6b028bcf358f@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.patch.6b028bcf358f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r438377625
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix b/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix
> @@ -0,0 +1,82 @@
> [...]
> +      type = types.port;
> +      default = 8332;
> +      description = ''
> +        RPC port number.
> +      '';
> +    };
> +
> +    refreshSeconds = mkOption {

Typically you would want a Prometheus exporter to fetch all metrics immediately whenever queried, so that way it's up to Prometheus to decide how often the scrape interval should be. Why is this exporter configured this way?
