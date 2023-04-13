From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Thu, 13 Apr 2023 17:54:22 +0000
Message-ID: <225401.rc1165858337@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163680090@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163680090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1165858337
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,102 @@
> [...]
> +        writeTextDir "/config.json" (builtins.toJSON content);
> +    in ''
> +      runHook preBuild
> +
> +      COMPOSER_HOME=${composerHome} \
> +      COMPOSER_VENDOR_DIR=${vendorDir} \
> +
> +      if [ ! -f "${src}/composer.lock" ] && [ ! -z "${composerLock}" ] && [ -f "${composerLock}" ]

That suffers from the same issues, only the syntax changed a bit.
