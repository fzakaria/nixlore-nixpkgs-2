From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 01 Oct 2021 14:38:33 +0000
Message-ID: <119638.rc720304733@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r720304733
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -460,10 +514,16 @@ in {
> [...]
>                  [ 'path' => '${cfg.home}/store-apps', 'url' => '/store-apps', 'writable' => true ],
>                ],
> -              'datadirectory' => '${cfg.home}/data',
> +              ${if (cfg.appstoreEnable != null)
> +                then '''appstoreenabled' => ${lib.boolToString cfg.appstoreEnable},''
> +                else (if (cfg.extraApps != { })
> +                      then '''appstoreenabled' => false,''
> +                      else "")}

Why don't we set this value at all here? Wouldn't it make sense to use upstream's default (i.e. `true`/`false`) here?
