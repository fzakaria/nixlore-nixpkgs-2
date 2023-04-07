From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 09:31:08 +0000
Message-ID: <225054.rc1160579786@nixpkgs.nixlore.dev>
In-Reply-To: <225054.rc1160389238@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.rc1160389238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160579786
X-GitHub-Login: jtojnar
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

I get the same output hash. Either Ryan forgot to update it, or it is still not reproducible enough.
