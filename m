From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Tue, 03 Aug 2021 20:37:52 +0000
Message-ID: <132573.rc682084652@nixpkgs.nixlore.dev>
In-Reply-To: <132573.rc682024802@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev> <132573.rc682024802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#discussion_r682084652
X-GitHub-Login: sternenseemann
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

Weird, this _should_ work as soon as you have `buildPackages.stdenv.cc` in `depsBuildBuild`:

```
nix-shell -E 'with import ./. {}; stdenv.mkDerivation { name = "foo"; depsBuildBuild = [ buildPackages.stdenv.cc ]; }'

[nix-shell:~/src/nix/nixpkgs]$ env | grep CC
CC=gcc
NIX_CC_FOR_BUILD=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0
NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
NIX_CC=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0
CC_FOR_BUILD=gcc
NIX_CC_WRAPPER_TARGET_BUILD_x86_64_unknown_linux_gnu=1
```
