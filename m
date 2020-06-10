From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Wed, 10 Jun 2020 21:39:45 +0000
Message-ID: <89267.rc438423432@nixpkgs.nixlore.dev>
In-Reply-To: <89267.rc438377625@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.rc438377625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r438423432
X-GitHub-Login: mmilata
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

Unfortunately that's how the exporter is written, to periodically poll the daemon. We can hardcode this to some low value and pretend that the option doesn't exist but I suppose it's better to not introduce such magic.
