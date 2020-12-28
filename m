From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: use settings from consul.io unit
Date: Mon, 28 Dec 2020 23:03:42 +0000
Message-ID: <107853.rc549512837@nixpkgs.nixlore.dev>
In-Reply-To: <107853.patch.3b910df04fcf@nixpkgs.nixlore.dev>
References: <107853@nixpkgs.nixlore.dev> <107853.patch.3b910df04fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107853#discussion_r549512837
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -229,26 +226,24 @@ in
> [...]
> -              --alert-addr=${cfg.alerts.listenAddr} \
> -              --consul-addr=${cfg.alerts.consulAddr} \
> -              ${optionalString cfg.alerts.watchChecks "--watch-checks"} \
> -              ${optionalString cfg.alerts.watchEvents "--watch-events"}
> -          '';
> -          User = if cfg.dropPrivileges then "consul" else null;
> -          Restart = "on-failure";
> +      (mkIf (cfg.alerts.enable) {

It looks like this got autoformatted. I'll revert.
