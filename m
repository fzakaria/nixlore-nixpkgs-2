From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Mon, 15 Mar 2021 12:33:52 +0000
Message-ID: <106492.rc594295497@nixpkgs.nixlore.dev>
In-Reply-To: <106492.rc593803992@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.rc593803992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r594295497
X-GitHub-Login: mohe2015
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

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix#L85 it's called the canonical location for NixOS so should be fine.
