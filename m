From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Thu, 26 Nov 2020 13:03:08 +0000
Message-ID: <104159.rc531014596@nixpkgs.nixlore.dev>
In-Reply-To: <104159.rc531011341@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev> <104159.rc531011341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#discussion_r531014596
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -388,11 +390,95 @@ in
> [...]
> +   fi
> + 
> +-  if test "$enable_zts" = "yes"; then
> ++  if test "$PHP_THREAD_SAFETY" = "yes"; then
> +     dnl The mm library is not thread-safe, and mod_mm.c refuses to compile.
> +     AC_MSG_ERROR(--with-mm cannot be combined with --enable-zts)
> +   fi
> +'')] ++lib.optional (lib.versionOlder php.version "7.4") [

What's wrong with adding it into its own file?
