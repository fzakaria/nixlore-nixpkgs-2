From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Wed, 10 Jun 2020 20:02:13 +0000
Message-ID: <89449.rc438376399@nixpkgs.nixlore.dev>
In-Reply-To: <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev> <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#discussion_r438376399
X-GitHub-Login: mdlayher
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

Would it be possible for you to check a metric exported by the exporter rather than the client library?
