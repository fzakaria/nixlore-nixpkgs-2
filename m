From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Mon, 26 Apr 2021 20:09:25 +0000
Message-ID: <120492.rc620613346@nixpkgs.nixlore.dev>
In-Reply-To: <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r620613346
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,72 @@
> [...]
> +          --path ${cfg.telemetryPath} \
> +          ${optionalString (cfg.socketPath != null) "--control-interface ${cfg.socketPath}"} \
> +          ${toString cfg.extraParams}
> +      '';
> +    };
> +  }] ++ [
> +    (mkIf config.services.nginx.enable {
> +      after = [ "unbound.service" ];

Why is this only needed if `nginx` is enabled?
