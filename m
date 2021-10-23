From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 04:07:14 +0000
Message-ID: <119110.rc734921626@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r734921626
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,444 @@
> [...]
> +          plugins = lib.mkDefault "/var/lib/peertube/storage/plugins/";
> +          client_overrides = lib.mkDefault "/var/lib/peertube/storage/client-overrides/";
> +        };
> +      }
> +      (lib.mkIf cfg.redis.enableUnixSocket { redis = { socket = "/run/redis/redis.sock"; }; })
> +    ];
> +
> +    systemd.tmpfiles.rules = [

it seems to me that since all the configs are set upon service start, we should add a `RuntimeDirectory` and make the directory into the starting script. That way it doesn't need any tmpfiles rules.
