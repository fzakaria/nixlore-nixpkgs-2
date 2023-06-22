From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Thu, 22 Jun 2023 11:28:34 +0000
Message-ID: <239151.rc1238395589@nixpkgs.nixlore.dev>
In-Reply-To: <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1238395589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -332,7 +332,12 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>          { name = "exif"; doCheck = false; }
>          { name = "ffi"; buildInputs = [ libffi ]; }
> -        { name = "fileinfo"; buildInputs = [ pcre2 ]; }
> +        {
> +          name = "fileinfo";
> +          buildInputs = [ pcre2 ];
> +          patches = lib.optionals (lib.versionAtLeast php.version "8.3")
> +            [ ../development/interpreters/php/fix-fileinfo-ext-php83.patch ];

Would be nice to include a comment with explanation and source too:


```suggestion
          patches = lib.optionals (lib.versionAtLeast php.version "8.3") [
            # Fix the extension unable to be loaded due to missing `get_module` function.
            # `ZEND_GET_MODULE` macro that creates it is conditional on `COMPILE_DL_FILEINFO` being defined.
            # https://github.com/php/php-src/issues/11408#issuecomment-1602106200
            ../development/interpreters/php/fix-fileinfo-ext-php83.patch
          ];
```
