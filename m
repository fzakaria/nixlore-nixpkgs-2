From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 23 Jul 2021 10:37:20 +0000
Message-ID: <119638.rc675471444@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r675471444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -547,21 +560,32 @@ in {
> [...]
> +
> +            #Install extra apps
> +            '' +
> +            builtins.concatStringsSep "\n" (
> +              lib.mapAttrsToList
> +                (name: target:
> +                  "ln -sf   ${target} ${cfg.home}/nix-apps/${name}")
> +                cfg.extraApps) +

I think it may be nicer, easier to read and perhaps less error-prone to use `buildEnv` to create a store-path with all apps inside. This can be replaced atomically then in `nextcloud-setup` by replacing the symlink on `${cfg.home}/nix-apps` only.
