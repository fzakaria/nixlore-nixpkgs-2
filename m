From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus ipsec exporter
Date: Wed, 27 Sep 2023 15:42:09 +0000
Message-ID: <206694.rc1338811843@nixpkgs.nixlore.dev>
In-Reply-To: <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
References: <206694@nixpkgs.nixlore.dev> <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206694#discussion_r1338811843
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix
> @@ -0,0 +1,21 @@
> [...]
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = false;
> +      User = "root"; # root user is required to access the ipsec control socket
> +      RuntimeDirectory = "prometheus-ipsec-exporter";
> +      ExecStart = ''
> +        ${pkgs.prometheus-ipsec-exporter}/bin/ipsec_exporter \
> +          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}

```suggestion
          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${utils.escapeSystemdExecArgs cfg.extraFlags}
```
