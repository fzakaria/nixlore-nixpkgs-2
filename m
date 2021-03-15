From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Mon, 15 Mar 2021 10:24:58 +0000
Message-ID: <106492.rc594213306@nixpkgs.nixlore.dev>
In-Reply-To: <106492.rc593803992@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.rc593803992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r594213306
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,186 @@
> [...]
> +      description = "Peertube";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "postgresql.service" "redis.service" ];
> +      wants = [ "postgresql.service" "redis.service" ];
> +
> +      environment.NODE_CONFIG_DIR = "${cfg.runtimeDir}/config";
> +      environment.NODE_ENV = "production";
> +      environment.HOME = cfg.package;

Hmm, where does that magic string `"/etc/ssl/certs/ca-certificates.crt"` come from? Could we perhaps add this conditional on some nixos variable? Or is `"/etc/ssl/certs/ca-certificates.crt"` the standard location always for certs in NixOS?
