From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 14:38:44 +0000
Message-ID: <96830.rc483029983@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483029983
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -590,6 +593,18 @@ let
> [...]
> +    unifi-poller = {
> +      nodeName = "unifi_poller";
> +      exporterConfig.enable = true;
> +      exporterTest = ''
> +        wait_for_unit("prometheus-unifi-poller-exporter.service")
> +        wait_for_open_port(9130)
> +        succeed(
> +            "curl -sSf localhost:9130/metrics | grep -q 'unifipoller_build_info{.\\+} 1'"

`grep -qE 'unifipoller_build_info{.+} 1'` ⇒ less confusing escaping
