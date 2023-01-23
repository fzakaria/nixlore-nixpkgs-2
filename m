From: "fballiano" <fballiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 19:37:27 +0000
Message-ID: <212296.rc1084469147@nixpkgs.nixlore.dev>
In-Reply-To: <212296.patch.d1c4df60f5dd@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev> <212296.patch.d1c4df60f5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#discussion_r1084469147
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/n98-magerun/default.nix b/pkgs/development/tools/misc/n98-magerun/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    php
> +    php.packages.composer
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    composer install --dev
> +    php -f vendor/bin/phing -dphar.readonly=0 -- dist_clean

note for reviewers: I couldn't use php.packages.phing because it wouldn't have allowed me to pass the "phar.readonly=0" parameter which is needed (by php security) in order to write to a phar.

At least I couldn't find a way to do it.
