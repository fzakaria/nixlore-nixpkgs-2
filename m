From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 12:15:40 +0000
Message-ID: <207194.rc1056809344@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056809344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +      path = with pkgs; [ bash ];
> +
> +      script = ''
> +        rm '${cfg.dataDir}/.env' -f
> +        ln -s ${configFile} '${cfg.dataDir}/.env'
> +
> +        # migrate db
> +        ${pkgs.php}/bin/php artisan migrate --force

Please use path of the systemd unit
