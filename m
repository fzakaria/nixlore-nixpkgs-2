From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Fri, 28 Apr 2023 13:00:51 +0000
Message-ID: <228714.rc1180376364@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#discussion_r1180376364
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -45,7 +45,7 @@ for i in $out/bin/* $out/libexec/gcc/*/*/*; do
>          ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib:$LIBSTDCXX_SO_DIR --force-rpath "$i"
>  done
>  
> -for i in $out/lib/librt-*.so $out/lib/libpcre*; do
> +for i in $out/lib/librt-*.so $out/lib/libpcre2*; do

This script runs against current bootstrapTools binaries that `nixpkgs` uses. It will have to have two worlds simultaneously:
- `grep` with `pcre`
- `grep` with `pcre2`

As it it fails to unpack current `bootstrapTools`:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/228714/merge#stdenv -L
...
bootstrap-tools> patching /nix/store/l4xssxrlz7mdpqr4blfh774q6v56849k-bootstrap-tools/lib/libpcre2*
bootstrap-tools> stat: No such file or directory
```
