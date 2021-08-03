From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Tue, 03 Aug 2021 23:14:31 +0000
Message-ID: <132573.rc682161549@nixpkgs.nixlore.dev>
In-Reply-To: <132573.patch.3e3e445d8df7@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev> <132573.patch.3e3e445d8df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#discussion_r682161549
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
> @@ -13,14 +13,15 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ readline ncurses openssl ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>    configureFlags = [ "--enable-threadsafe" "--disable-tcl" ];
>  
>    CFLAGS = [ "-DSQLITE_ENABLE_COLUMN_METADATA=1" "-DSQLITE_SECURE_DELETE=1" "-DSQLITE_ENABLE_UNLOCK_NOTIFY=1" "-DSQLITE_HAS_CODEC" ];
>    LDFLAGS = lib.optional (readline != null) "-lncurses";
> +  BUILD_CC = "$(CC_FOR_BUILD)";

I think the following is a bit easier to follow, at least not as weird as having make-style variable expansions in ordinary environment variables:

```suggestion
  makeFlags = [ "BUILD_CC=$(CC_FOR_BUILD)" ];
```
