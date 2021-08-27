From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add support for debuginfod
Date: Fri, 27 Aug 2021 04:11:55 +0000
Message-ID: <112455.rc697139056@nixpkgs.nixlore.dev>
In-Reply-To: <112455.rc697107945@nixpkgs.nixlore.dev>
References: <112455@nixpkgs.nixlore.dev> <112455.rc697107945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112455#discussion_r697139056
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -48,7 +49,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ncurses readline gmp mpfr expat libipt zlib guile ]
>      ++ lib.optional pythonSupport python3
> -    ++ lib.optional doCheck dejagnu;
> +    ++ lib.optional doCheck dejagnu
> +    ++ lib.optional debuginfodSupport (elfutils.override { debuginfodSupport = true; });

Thank you!
