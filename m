From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fixed building with cliSupport = false
Date: Sat, 27 Mar 2021 08:23:42 +0000
Message-ID: <114173.rc602689736@nixpkgs.nixlore.dev>
In-Reply-To: <114173.rc602651165@nixpkgs.nixlore.dev>
References: <114173@nixpkgs.nixlore.dev> <114173.rc602651165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114173#discussion_r602689736
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -123,7 +123,9 @@ let
>                  postBuild = ''
>                    cp ${extraInit} $out/lib/php.ini
>  
> -                  wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
> +                  if test -e $out/bin/php; then

Agree with @etu, besides the other cases do not use this.
