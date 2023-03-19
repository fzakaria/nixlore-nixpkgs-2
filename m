From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 11:54:58 +0000
Message-ID: <221845.rc1141341423@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032561@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141341423
X-GitHub-Login: jtojnar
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

Well, the Nixpkgs’s PHP infrastructure relies on this to enable even the default extensions like PDO or session so without this, it will not have almost any.

Specifically, when it [sets `PHP_INI_SCAN_DIR` to empty string](https://github.com/composer/xdebug-handler/blob/cf19e3380ffd84cea4a2cbfcc599ea07ef01f18a/src/XdebugHandler.php#L443), wrapper would [ignore the default value provided with `--set-default` ](https://github.com/NixOS/nixpkgs/blob/5911be300ddffbb55c9f7af2a06132c2de61acf1/pkgs/build-support/setup-hooks/make-wrapper.sh#L130).

But maybe we should not use `PHP_INI_SCAN_DIR` to control extensions and instead patch PHP to also respect `NIX_PHP_INI_SCAN_DIR` or `NIX_PHP_ENABLE_EXTENSION` which the packages like xdebug-handler would leave alone.
