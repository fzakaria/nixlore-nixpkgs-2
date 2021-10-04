From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Mon, 04 Oct 2021 07:12:20 +0000
Message-ID: <119638.rc721094781@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc720304733@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc720304733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r721094781
X-GitHub-Login: beardhatcode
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

Because this may break existing configurations. If users have set `appstoreenabled' => false,` in their own `config.php`, our `override.config.php` will enable their appstore. I opted to only override the property if it is explicitly set by the user (by setting `appstoreEnable` or using `extraApps`)
