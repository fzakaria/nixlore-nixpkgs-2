From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Fri, 23 Jun 2023 20:34:17 +0000
Message-ID: <239151.rc1240351935@nixpkgs.nixlore.dev>
In-Reply-To: <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1240351935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -556,7 +560,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>          { name = "tidy"; configureFlags = [ "--with-tidy=${html-tidy}" ]; doCheck = false; }
>          {
>            name = "tokenizer";
> -          patches = [ ../development/interpreters/php/fix-tokenizer-php81.patch ];
> +          patches = lib.optionals (lib.versionAtLeast php.version "8.1")

This is redundant now that PHP 8.0 is not supported.
