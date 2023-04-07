From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 19:36:56 +0000
Message-ID: <225054.rc1160920583@nixpkgs.nixlore.dev>
In-Reply-To: <225054.rc1160884271@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.rc1160884271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160920583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      substituteInPlace composer.json \
> +        --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
> +        --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
> +      ${php.packages.composer}/bin/composer install --no-interaction --optimize-autoloader --no-dev --no-scripts

What's the difference between `phpPackages.composer` and `php.packages.composer` ?
