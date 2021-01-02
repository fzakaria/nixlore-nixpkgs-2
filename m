From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-json-exporter: unstable-2017-10-06 -> 0.2.0
Date: Sat, 02 Jan 2021 01:34:27 +0000
Message-ID: <108179.rc550829169@nixpkgs.nixlore.dev>
In-Reply-To: <108179.patch.3f94c66ee121@nixpkgs.nixlore.dev>
References: <108179@nixpkgs.nixlore.dev> <108179.patch.3f94c66ee121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108179#discussion_r550829169
X-GitHub-Login: lukegb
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

This test doesn't seem to pass: https://github.com/NixOS/nixpkgs/pull/108179/checks?check_run_id=1634971193

```
Exception: command `curl -sSf 'localhost:7979/metrics?target=http://localhost' | grep -q 'json_test_metric 1'` failed (exit code 1)
```
