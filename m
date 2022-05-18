From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Wed, 18 May 2022 12:41:42 +0000
Message-ID: <140898.rc875844400@nixpkgs.nixlore.dev>
In-Reply-To: <140898.rc875023378@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.rc875023378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875844400
X-GitHub-Login: pnmadelaine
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

`root` in `mkRoot` is a string, `mkRoot` should only create a symbolic link to `var/lib/nextcloud/`. I just checked on my server and that's indeed what's done.
Maybe this is a bit dirty, I did it because when using the `root` keyword in the nginx config, nginx is still searching for the entire url path inside that root. 
Maybe there is a way to tell nginx to remove the webroot from the path.
