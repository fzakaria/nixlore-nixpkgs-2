From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 12:07:29 +0000
Message-ID: <221845.rc1141344700@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032561@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141344700
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -170,19 +170,19 @@ let
>                ln -s ${extraInit} $out/lib/php.ini
>  
>                if test -e $out/bin/php; then
> -                wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
> +                wrapProgram $out/bin/php --set-default PHP_INI_SCAN_DIR $out/lib

Yup, that is exactly intended. If I provide a custom ini path it's my duty to load the extensions I want. Case in point, `composer/xdebug-handler` will replicate all but the xdebug config when using the persistent option
