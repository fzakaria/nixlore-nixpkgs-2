From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Tue, 27 Apr 2021 16:19:33 +0000
Message-ID: <120492.rc621378639@nixpkgs.nixlore.dev>
In-Reply-To: <120492.rc620614727@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.rc620614727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r621378639
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,72 @@
> [...]
> +        Additional parameters passed to <command>unbound-telemetry</command>.
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = mkMerge ([{
> +    serviceConfig = {
> +      # User = "unbound";

Accessing the shared memory segment seems to work already without a normal user, with `DynamicUser` enabled. As mentioned, metric collection from shared memory is not yet implemented.
