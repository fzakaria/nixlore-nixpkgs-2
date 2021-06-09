From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php.extensions: Updates to multiple extensions
Date: Wed, 09 Jun 2021 13:07:29 +0000
Message-ID: <126351.rc648283100@nixpkgs.nixlore.dev>
In-Reply-To: <126351.patch.565885bb4b82@nixpkgs.nixlore.dev>
References: <126351@nixpkgs.nixlore.dev> <126351.patch.565885bb4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126351#discussion_r648283100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
> @@ -10,37 +10,27 @@ buildPecl {
> [...]
> -         elif test -f "$phpincludedir/ext/igbinary/igbinary.h"; then
> -           igbinary_inc_path="$phpincludedir"
> -      +  elif test -f "${php.extensions.igbinary.dev}/include/ext/igbinary/igbinary.h"; then
> -      +    igbinary_inc_path="${php.extensions.igbinary.dev}/include"
> -         fi
> -         if test "$igbinary_inc_path" = ""; then
> -           AC_MSG_WARN([Cannot find igbinary.h])
>      '')

I don't think we should inline patches. Can we move this to an actual patchfile that uses substituteAll?
