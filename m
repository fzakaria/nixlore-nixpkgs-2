From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Fri, 07 Apr 2023 13:14:18 +0000
Message-ID: <214063.rc1160693376@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1158965405@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1158965405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1160693376
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +              fastcgi_pass unix:${config.services.phpfpm.pools.anuko-time-tracker.socket};
> +            '';
> +          };
> +        };
> +      };
> +    };
> +
> +    services.mysql = lib.mkIf cfg.database.createLocally {

The upstream project only supports MySQL. Postgres may or may not work, depending on what SQL syntax the developer is using, but there could be incompatibilities. I personally prefer to use Postgres or even sqlite, but for now I don't want to intrude too much on the upstream dev's architectural design decisions.

I wonder what the common Nix community policy is on where to draw the line between packaging software and attempting to enhance it. Since it's my first PR to nixpkgs, I try to stay conservative.
