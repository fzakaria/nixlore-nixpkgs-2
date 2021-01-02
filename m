From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-json-exporter: unstable-2017-10-06 -> 0.2.0
Date: Sat, 02 Jan 2021 12:09:56 +0000
Message-ID: <108179.rc550875839@nixpkgs.nixlore.dev>
In-Reply-To: <108179.rc550829169@nixpkgs.nixlore.dev>
References: <108179@nixpkgs.nixlore.dev> <108179.rc550829169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108179#discussion_r550875839
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -241,7 +242,9 @@ let
>          wait_for_open_port(80)
>          wait_for_unit("prometheus-json-exporter.service")
>          wait_for_open_port(7979)
> -        succeed("curl -sSf localhost:7979/metrics | grep -q 'json_test_metric 1'")
> +        succeed(
> +            "curl -sSf 'localhost:7979/metrics?target=http://localhost' | grep -q 'json_test_metric 1'"

Oh yeah, I missed switching to the probe endpoint. Thanks for the hint :+1:
