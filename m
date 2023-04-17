From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:57:44 +0000
Message-ID: <225401.rc1168576796@nixpkgs.nixlore.dev>
In-Reply-To: <225401.r1387859335@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.r1387859335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168576796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,145 @@
> [...]
> +        runHook preBuild
> +
> +        COMPOSER_CACHE_DIR=cache \
> +        COMPOSER_HOME=${composerHome} \
> +        composer install \
> +          ${lib.optionalString (noDev == true) "--no-dev"} \
> +          ${lib.optionalString (noScripts == true) "--no-scripts"} \
> +          ${lib.optionalString (noPlugins == true) "--no-plugins"} \

```suggestion
          ${lib.optionalString noDev "--no-dev"} \
          ${lib.optionalString noScripts "--no-scripts"} \
          ${lib.optionalString noPlugins "--no-plugins"} \
```
