From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Tue, 01 Sep 2020 11:20:40 +0000
Message-ID: <96830.rc481063688@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r481063688
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to disable the prometheus ouput plugin.
> +        '';
> +      };
> +      http_listen = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0:9130";

Can we use `[::]:9130` here instead? Unless the software does silly things, it will listen on IPv4 too by binding this address, and connecting to the host via a DNS name will work more reliably.
