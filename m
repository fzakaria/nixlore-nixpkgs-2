From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Tue, 03 Aug 2021 19:08:06 +0000
Message-ID: <132573.rc682028787@nixpkgs.nixlore.dev>
In-Reply-To: <132573.rc682024802@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev> <132573.rc682024802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#discussion_r682028787
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
> @@ -13,14 +13,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ readline ncurses openssl tcl ];
> +  buildInputs = [ readline ncurses openssl ];
>  
>    configureFlags = [ "--enable-threadsafe" "--disable-tcl" ];
>  
>    CFLAGS = [ "-DSQLITE_ENABLE_COLUMN_METADATA=1" "-DSQLITE_SECURE_DELETE=1" "-DSQLITE_ENABLE_UNLOCK_NOTIFY=1" "-DSQLITE_HAS_CODEC" ];
>    LDFLAGS = lib.optional (readline != null) "-lncurses";
> +  BUILD_CC = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";

```
[nix-shell:~/proj/nixpkgs]$ env | grep gcc
CC=x86_64-unknown-linux-musl-gcc
NIX_CC=/nix/store/svlxmzq6yacrgyp4caj9n1nng7srp8a7-x86_64-unknown-linux-musl-stage-final-gcc-wrapper-10.3.0
PATH=[...]

[nix-shell:~/proj/nixpkgs]$
