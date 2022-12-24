From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 12:16:17 +0000
Message-ID: <207194.rc1056810404@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056810404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +        ${pkgs.php}/bin/php artisan migrate --force
> +
> +        ${pkgs.php}/bin/php artisan route:cache
> +        ${pkgs.php}/bin/php artisan view:cache
> +        ${pkgs.php}/bin/php artisan config:cache
> +
> +
> +        chown -R ${user}:${group} '${cfg.dataDir}'/. # change user/group to pixelfed user and nginx group

This is very expensive if your instance has many files. I don't think we need to do this on every start.
