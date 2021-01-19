From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 17:44:21 +0000
Message-ID: <109711.rc560365626@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc560305281@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc560305281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560365626
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,320 @@
> [...]
> +      '';
> +      type = types.str;
> +    };
> +
> +    appURL = mkOption {
> +      description = ''
> +        The root URL that you want to host BookStack on. All URLs in BookStack will be generated using this value.
> +        If you change this in the future you may need to run a command to update stored URLs in the database. Command example: php artisan bookstack:update-url https://old.example.com https://new.example.com

If you run `php artisan config:cache` with either a `.env` file in place, or simply by setting environment variables, these values will be cached under `/bootstrap/cache/config.php` and the `.env` file won't be read anymore... so it isn't clear exactly the best approach here (two obvious options, one of which you have taken).

I'll think about this some more, but what you are doing is fine as long as you protect the permissions on that file :+1:
