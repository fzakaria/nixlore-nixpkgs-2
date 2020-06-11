From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Thu, 11 Jun 2020 13:04:34 +0000
Message-ID: <89449.rc438765587@nixpkgs.nixlore.dev>
In-Reply-To: <89449.rc438376399@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev> <89449.rc438376399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#discussion_r438765587
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -202,6 +202,46 @@ let
> [...]
> +        };
> +      };
> +      exporterTest = ''
> +        wait_for_unit("lnd.service")
> +        wait_for_open_port(10009)
> +        wait_for_unit("prometheus-lnd-exporter.service")
> +        wait_for_open_port(9092)
> +        succeed("curl -sSf localhost:9092/metrics | grep -q '^promhttp_metric_handler'")

If it is too much overhead to actually bootstrap an environment for the exporter to work as intended, I think it is fine to only check if the module is compatible with the current exporter package. This should make it less likely that someone updates the exporter package without touching the module and thereby unknowingly causing incompatibilities, which has happened before :).
