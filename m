From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Tue, 01 Sep 2020 11:14:09 +0000
Message-ID: <96830.rc481060378@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.aaf0002f68d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r481060378
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
> @@ -0,0 +1,32 @@
> [...]
> +    };
> +  });
> +
> +in {
> +  port = 9130;
> +
> +  extraOpts = options.services.unifi-poller.unifi // {
> +    debug = mkEnableOption "debugging output, also error reporting via prometheus.";

Should we maybe separate the two notions? If running this in production, I'd expect errors to be reported to prometheus even if debugging output is disabled.
