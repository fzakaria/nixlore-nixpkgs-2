From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Tue, 28 Jun 2022 04:23:01 +0000
Message-ID: <179155.rc908015925@nixpkgs.nixlore.dev>
In-Reply-To: <179155.rc906865306@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev> <179155.rc906865306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#discussion_r908015925
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -308,7 +308,6 @@ in
>          StateDirectory = mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
>          LogsDirectory = mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
>          Restart = "on-abnormal";
> -        SupplementaryGroups = mkIf (length acmeVHosts != 0) [ "acme" ];

Currently, I only set default `group`.
