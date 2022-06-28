From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Tue, 28 Jun 2022 04:10:24 +0000
Message-ID: <179155.rc908011123@nixpkgs.nixlore.dev>
In-Reply-To: <179155.rc906865306@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev> <179155.rc906865306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#discussion_r908011123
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

> Removing this would be a pretty significantly breaking change

IMHO, this should not cause any break.

> [a default group is set](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L689)

Is only setting `group` enough? Or should I also add `webroot`, `dnsProvider` and `extraDomains` like [nginx](https://github.com/NixOS/nixpkgs/blob/2e03101f0166d24cd41e8ef38b7efea01d41159b/nixos/modules/services/web-servers/apache-httpd/default.nix#L689-L699) does?
