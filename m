From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus ipsec exporter
Date: Wed, 27 Sep 2023 15:41:02 +0000
Message-ID: <206694.rc1338810103@nixpkgs.nixlore.dev>
In-Reply-To: <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
References: <206694@nixpkgs.nixlore.dev> <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206694#discussion_r1338810103
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix
> @@ -0,0 +1,21 @@
> [...]
> +  cfg = config.services.prometheus.exporters.ipsec;
> +in
> +{
> +  port = 9536;
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = false;
> +      User = "root"; # root user is required to access the ipsec control socket

are you sure this can't be done with a capability? even if it's `CAP_NET_ADMIN`?
