From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Mon, 15 Feb 2021 18:08:11 +0000
Message-ID: <113100.rc576358695@nixpkgs.nixlore.dev>
In-Reply-To: <113100.rc576319333@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev> <113100.rc576319333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#discussion_r576358695
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -392,8 +389,39 @@ in
> [...]
> +            # Access write directories
> +            ReadWritePaths = [ cfg.dataDir ];
> +            # Capabilities
> +            CapabilityBoundingSet = "";
> +            # Security
> +            NoNewPrivileges = true;
> +            # Sandboxing
> +            ProtectSystem = "strict";

Have not tried. Don't know how to use `systemd.services.*.confinement`.
