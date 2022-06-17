From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Fri, 17 Jun 2022 07:14:49 +0000
Message-ID: <140898.rc899831740@nixpkgs.nixlore.dev>
In-Reply-To: <140898.rc875023378@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.rc875023378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r899831740
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -888,8 +899,25 @@ in {
> [...]
> +          installPhase = ''
> +            export target=$out${webroot}
> +            mkdir -p $(dirname $target)
> +            ln -s ${root} $target
> +          '';
> +        };
> +        root = mkRoot "nextcloud-webroot" cfg.package;
> +        approot = mkRoot "nextcloud-approot" cfg.home;

Oof sorry, you're absolutely right!
