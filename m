From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Sun, 20 Nov 2022 12:03:55 +0000
Message-ID: <147305.rc1027277761@nixpkgs.nixlore.dev>
In-Reply-To: <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r1027277761
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -171,34 +171,27 @@ in
> [...]
> +        ExecReload = [ "" "${cfg.package}/bin/caddy reload --config ${configJSON}" ];
> +
>          User = cfg.user;
>          Group = cfg.group;
> +        ReadWriteDirectories = cfg.dataDir;
>          Restart = "on-abnormal";
> -        AmbientCapabilities = "cap_net_bind_service";
> -        CapabilityBoundingSet = "cap_net_bind_service";

Why are those not needed any more?
