From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Thu, 11 Jun 2020 00:36:19 +0000
Message-ID: <89449.rc438480261@nixpkgs.nixlore.dev>
In-Reply-To: <89449.rc438376399@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev> <89449.rc438376399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#discussion_r438480261
X-GitHub-Login: mmilata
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

It seems that in order for an actual metric to be exported the lnd daemon needs to be synced with bitcoind and have wallet generated. Although it should be possible to test this without internet access by running both daemons in "regtest" mode, the setup is quite non-trivial:(
