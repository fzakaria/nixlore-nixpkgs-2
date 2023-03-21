From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Tue, 21 Mar 2023 19:25:16 +0000
Message-ID: <221845.rc1143894817@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032561@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1143894817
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

> What composer/xdebug-handler does under the hood is to copy all of the current configuration except the settings that enable xdebug.

I missed that xdebug-handler does this when skimming the code. If every major tool uses xdebug-handler or implements similar feature, it should not be such a problem then.

Since
- the [original change](https://github.com/NixOS/nixpkgs/pull/125405) have been reverted due to issues with duplicates but that should not happen with `--set-default`,
- the [previous attempt](https://github.com/NixOS/nixpkgs/pull/157287) just appears to have stalled (maybe due to lack of confidence), and
- the other issue I vaguely recalled was actually caused by the tool running `php` with `-n` flag

I retract my objection.
