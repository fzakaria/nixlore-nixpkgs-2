From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Wed, 28 Jul 2021 19:12:06 +0000
Message-ID: <131843.rc678582481@nixpkgs.nixlore.dev>
In-Reply-To: <131843.patch.7fac5898af6a@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev> <131843.patch.7fac5898af6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#discussion_r678582481
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -120,12 +120,8 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  # Required for $SQLCIPHER_LIB which contains "/build/" inside the path:
> -  noAuditTmpdir = true;
> -
>    preFixup = ''
> -    export SQLCIPHER_LIB="$out/lib/Signal/resources/app.asar.unpacked/node_modules/better-sqlite3/build/Release/better_sqlite3.node"
> -    test -x "$SQLCIPHER_LIB" # To ensure the location hasn't changed
> +    export SQLCIPHER_LIB="${sqlcipher}/lib/libsqlcipher.so"

We can also drop `$SQLCIPHER_LIB` then (was only a dirty "hack" for the test).
