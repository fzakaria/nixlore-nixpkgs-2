From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Sun, 14 Nov 2021 21:45:54 +0000
Message-ID: <144564.rc748914305@nixpkgs.nixlore.dev>
In-Reply-To: <144564.patch.968d18045263@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.patch.968d18045263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r748914305
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/php/default.nix b/pkgs/test/php/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    checking "that imagick is not present by default"
> +    $php/bin/php -r 'exit(extension_loaded("imagick") ? 1 : 0);' && ok || nok
> +
> +    phpWithImagick="${php.withExtensions ({ all, ... }: [ all.imagick ])}"
> +    checking "that imagick extension is present when enabled"
> +    $phpWithImagick/bin/php -r 'exit(extension_loaded("imagick") ? 0 : 1);' && ok || nok
> +  '';

```suggestion
  withExtensions-enables-previously-disabled-extensions = 
    runTest "php-test-withExtensions-enables-previously-disabled-extensions" ''
      php="${php}"

      checking "that imagick is not present by default"
      $php/bin/php -r 'exit(extension_loaded("imagick") ? 1 : 0);' && ok || nok

      phpWithImagick="${php.withExtensions ({ all, ... }: [ all.imagick ])}"
      checking "that imagick extension is present when enabled"
      $phpWithImagick/bin/php -r 'exit(extension_loaded("imagick") ? 0 : 1);' && ok || nok
    '';
```
