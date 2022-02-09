From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Wed, 09 Feb 2022 11:01:40 +0000
Message-ID: <158586.rc802540680@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r802540680
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,394 @@
> [...]
> +        ${pkgs.php}/bin/php artisan config:clear
> +        ${pkgs.php}/bin/php artisan view:clear
> +        ${pkgs.php}/bin/php artisan config:cache
> +        ${pkgs.php}/bin/php artisan passport:install
> +        #${pkgs.php}/bin/php artisan route:cache
> +        #${pkgs.php}/bin/php artisan view:cache
> +      '';
> +    };

For the .env file creation, please have a look at the [newest bookstack version](https://github.com/NixOS/nixpkgs/blob/9fc8e0bb56e58f35f5f8bc1323e1325595b4cd89/nixos/modules/services/web-apps/bookstack.nix#L364). It is much cleaner and the proper nix way.
