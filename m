From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 17:12:38 +0000
Message-ID: <109711.rc560342821@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560342821
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +let
> +  package = (import ./composition.nix {
> +    inherit pkgs system;
> +    noDev = true; # Disable development dependencies
> +  }).overrideAttrs (attrs : {
> +    installPhase = attrs.installPhase + ''
> +      rm -R $out/storage $out/public/uploads

I believe the following environment variables are what you need for `bootstrap/cache`: `APP_SERVICES_CACHE`, `APP_PACKAGES_CACHE`, `APP_CONFIG_CACHE`, `APP_ROUTES_CACHE`, and `APP_EVENTS_CACHE`.

You could set them as follows:
```
APP_SERVICES_CACHE=/var/cache/bookstack/services.php
APP_PACKAGES_CACHE=/var/cache/bookstack/packages.php
APP_CONFIG_CACHE=/var/cache/bookstack/config.php
APP_ROUTES_CACHE=/var/cache/bookstack/routes-v7.php
APP_EVENTS_CACHE=/var/cache/bookstack/events.php
```

This would allow you to run initialization commands like `php artisan config:cache`, `php artisan route:cache`, `php artisan view:cache`, etc... which should have a **significant** improvement. Additionally, this *may* solve the issue I mentioned about `php artisan` commands not working. Just make sure `/var/cache` has strict permissions (`0700`) and is owned exclusively for read/write access to the `bookstack` user.

And to be clear - no I have not tested any of this... **but** I do a fair bit of (imperative) devops for Laravel developers.
