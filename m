From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 20:00:00 +0000
Message-ID: <225401.rc1163265373@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163265373
X-GitHub-Login: jtojnar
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

This will silently do nothing when `composerLock` is given wrong path and `composer.lock` exists in `src`.
