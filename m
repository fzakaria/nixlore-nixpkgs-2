From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 07:42:07 +0000
Message-ID: <119110.rc734938454@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc734921626@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc734921626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r734938454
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

Why do you need to change the permissions, can you not just mkdir ?
