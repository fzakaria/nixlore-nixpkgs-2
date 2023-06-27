From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Tue, 27 Jun 2023 07:21:29 +0000
Message-ID: <214063.rc1243253990@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1158965405@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1158965405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1243253990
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

Upstream project only supports MySQL, unfortunately.
