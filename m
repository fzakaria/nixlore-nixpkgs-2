From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 14:34:00 +0000
Message-ID: <119110.rc611197691@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611197691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +      } // cfgService;
> +    };
> +
> +    systemd.services.peertube = {
> +      description = "PeerTube daemon";
> +      after = [ "network.target" ]
> +        ++ (if redisActuallyCreateLocally then [ "redis.service" ] else [])
> +        ++ (if databaseActuallyCreateLocally then [ "postgresql.service" "peertube-init-db.service" ] else []);

```suggestion
        ++ lib.optionals redisActuallyCreateLocally [ "redis.service" ]
        ++ lib.optionals databaseActuallyCreateLocally [ "postgresql.service" "peertube-init-db.service" ];
```
