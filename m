From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Tue, 03 Aug 2021 19:11:23 +0000
Message-ID: <132573.rc682030898@nixpkgs.nixlore.dev>
In-Reply-To: <132573.rc682024802@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev> <132573.rc682024802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#discussion_r682030898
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

Setting it to `$CC` (the musl cross-compiler) would work for `pkgsStatic.sqlcipher`, since the produced binaries can run on the build machine as well, but what I currently have also works for `pkgsCross.aarch64-multiplatform.sqlcipher`.
