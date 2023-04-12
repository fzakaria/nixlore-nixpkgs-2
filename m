From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 12 Apr 2023 06:31:07 +0000
Message-ID: <225401.rc1163680090@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163680090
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

The first check would disallow overriding a lock existing in a source and the third would silently ignore broken 
`composerLock`

```suggestion
      if [[ ! -z "${composerLock}" ]]
```
