From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 17 May 2022 16:20:33 +0000
Message-ID: <140898.rc875023378@nixpkgs.nixlore.dev>
In-Reply-To: <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875023378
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

This seems problematic: `cfg.home` is `root` inside `mkRoot` and thus it's apparently attempted to copy `/var/lib/nextcloud` into the store, correct? (because of `${root}` in the derivation). Also, how about simply using `pkgs.runCommand` here?
