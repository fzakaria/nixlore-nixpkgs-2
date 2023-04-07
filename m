From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 02:25:50 +0000
Message-ID: <225054.rc1160389238@nixpkgs.nixlore.dev>
In-Reply-To: <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160389238
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildPhase = ''
> +    patchShebangs .
> +    substituteInPlace composer.json \
> +      --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
> +      --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
> +
> +    composer dump-autoload --optimize --no-dev

The `dump-autoload` step is not required here.

I succeeded to reproduce builds using the fixed-output hash: `sha256-iIy589rVG384qBr5bHdnXvzhkIXuYldEx6LLvGNDN5w=`
