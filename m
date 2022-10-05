From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [DRAFT] monica: init at 3.7.0 & nixos-module
Date: Wed, 05 Oct 2022 12:48:39 +0000
Message-ID: <162775.rc987882570@nixpkgs.nixlore.dev>
In-Reply-To: <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
References: <162775@nixpkgs.nixlore.dev> <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162775#discussion_r987882570
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -0,0 +1,457 @@
> [...]
> +      APP_PACKAGES_CACHE = "/run/monica/cache/packages.php";
> +      APP_CONFIG_CACHE = "/run/monica/cache/config.php";
> +      APP_ROUTES_CACHE = "/run/monica/cache/routes-v7.php";
> +      APP_EVENTS_CACHE = "/run/monica/cache/events.php";
> +      SESSION_SECURE_COOKIE = tlsEnabled;
> +    };
> +
> +    environment.systemPackages = [ artisan ];

Should `artisan` be added to `systemPackages`?

What's the use-case for this script exactly?

If it is similar to `paperless`'s `manage.py` script, can we do the same thing that is done in that module and simply write a wrapper in the service's data directory?
