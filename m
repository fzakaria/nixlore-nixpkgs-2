From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 12 Apr 2023 06:18:53 +0000
Message-ID: <225401.rc1163670938@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163263869@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163263869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163670938
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +    configurePhase = ''
> +      runHook preConfigure
> +
> +      if [ -f ${src}/composer.lock ]
> +      then
> +        cp -f ${src}/composer.lock composer.lock
> +      fi

Couldn't get it working properly. In the end, I moved everything in `buildPhase`.
