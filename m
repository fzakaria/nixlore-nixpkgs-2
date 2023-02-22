From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Wed, 22 Feb 2023 05:31:53 +0000
Message-ID: <216450.rc1113855295@nixpkgs.nixlore.dev>
In-Reply-To: <216450.patch.bde2e484828a@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev> <216450.patch.bde2e484828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#discussion_r1113855295
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $tools/bin
>      cp tools/{ldb,sst_dump}${stdenv.hostPlatform.extensions.executable} $tools/bin/
>    '' + lib.optionalString stdenv.isDarwin ''
> -    ls -1 $tools/bin/* | xargs -I{} install_name_tool -change "@rpath/librocksdb.7.dylib" $out/lib/librocksdb.dylib {}
> +    ls -1 $tools/bin/* | xargs -I{} ${stdenv.cc.bintools.targetPrefix}install_name_tool -change "@rpath/librocksdb.7.dylib" $out/lib/librocksdb.dylib {}

`stdenv.cc.targetPrefix` == `stdenv.cc.bintools.targetPrefix`, and is what we use other places in-tree.

```suggestion
    ls -1 $tools/bin/* | xargs -I{} ${stdenv.cc.targetPrefix}install_name_tool -change "@rpath/librocksdb.7.dylib" $out/lib/librocksdb.dylib {}
```
