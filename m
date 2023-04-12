From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 12 Apr 2023 06:19:12 +0000
Message-ID: <225401.rc1163671185@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163265373@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163265373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163671185
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +      then
> +        cp -f ${src}/composer.lock composer.lock
> +      fi
> +
> +      if [ -f ${composerLock} ]
> +      then
> +        cp -f ${composerLock} composer.lock
> +      fi

Since I moved it in `buildPhase`, the first `if` is now gone.
