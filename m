From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 17:19:52 +0000
Message-ID: <96830.rc483137191@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483029983@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483029983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483137191
X-GitHub-Login: elseym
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

for some it might be 🙂
i'm inclined to keep like this for now since it is in line with the style of rest of the tests here.
