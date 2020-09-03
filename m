From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 14:39:26 +0000
Message-ID: <96830.rc483030453@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483030453
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -646,24 +661,27 @@ let
>      };
>    };
>  in
> -mapAttrs (exporter: testConfig: (makeTest {
> +mapAttrs (exporter: testConfig: (makeTest (let
> +  nodeName = if testConfig ? nodeName then testConfig.nodeName else exporter;

`nodeName = testConfig.nodeName or exporter;`. See [manual](https://nixos.org/manual/nix/stable/#idm140737321998560) for docs on the `or` operator
