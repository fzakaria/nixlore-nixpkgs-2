From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:45:48 +0000
Message-ID: <243050.rc1261058268@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261037227@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261037227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261058268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        StateDirectoryMode = "0750";
> +      })
> +      (lib.mkIf (cfg.dataDir != "/var/lib/libretranslate") {
> +        ReadWritePaths = cfg.dataDir;
> +      })];
> +    };
> +
> +    services.nginx = lib.mkIf cfg.configureNginx {

This is not out of scope at all. A lot of bigger modules like nextcloud do the same to make it easy to use the service.

> for example, https, or maybe proxy_cache

It isn't, you can just configure https for the virtualHost and the domain and the module system will merge the settings together.
