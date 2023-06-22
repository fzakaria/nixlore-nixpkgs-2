From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Thu, 22 Jun 2023 11:29:56 +0000
Message-ID: <239151.rc1238396856@nixpkgs.nixlore.dev>
In-Reply-To: <239151.rc1238395589@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.rc1238395589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1238396856
X-GitHub-Login: drupol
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

I'm pretty sure this will be fixed in the next alpha, but ok, I'll take care of this after lunch
