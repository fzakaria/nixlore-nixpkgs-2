From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Fri, 02 Sep 2022 16:18:43 +0000
Message-ID: <188296.c1235686628@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1235686628
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the moving of `makeWrapper` to `nativeBuildInputs` https://github.com/NixOS/nixpkgs/pull/189485  and tried:

```
# nix-build -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm --show-trace
```

The error I get with these changes is:

```
configure: error: no such option: --disable-shared
error: builder for '/nix/store/z941vrza37i76hkb3rx5hh2328nprk8j-nodejs-static-aarch64-unknown-linux-musl-14.20.0.drv' failed with exit code 2;
       last 10 log lines:
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.guess
       > configuring
       > fixing libtool script ./deps/cares/ltmain.sh
       > ./deps/cares/configure
       > configure flags: --prefix=/nix/store/lqlbldrvxy5qp7czdisrcllwkkvz2qvk-nodejs-static-aarch64-unknown-linux-musl-14.20.0 --shared-libuv --shared-libuv-libpath=/nix/store/gvg9yfmgs3c4pnn8jf6np2m3cs4g804h-libuv-static-aarch64-unknown-linux-musl-1.44.2/lib --shared-openssl --shared-openssl-libpath=/nix/store/hvf53y329lwb1jlqi5pn43vdhjsg5fa8-openssl-static-aarch64-unknown-linux-musl-1.1.1q/lib --shared-zlib --shared-zlib-libpath=/nix/store/44r499hbn00hfiamhpvvd2dyacfkn0m9-zlib-static-aarch64-unknown-linux-musl-1.2.12/lib --with-intl=system-icu --without-dtrace --cross-compiling --without-intl --without-snapshot --dest-cpu=arm64 --enable-static --disable-shared --disable-shared
       > Node.js configure: Found Python 3.10.6...
       > Usage: configure [options]
       >
       > configure: error: no such option: --disable-shared
       For full logs, run 'nix log /nix/store/z941vrza37i76hkb3rx5hh2328nprk8j-nodejs-static-aarch64-unknown-linux-musl-14.20.0.drv'.
error: 1 dependencies of derivation '/nix/store/579k1vwq137rq34z2glyq5fyjc32s2zj-elm-static-aarch64-unknown-linux-musl-0.19.1.drv' failed to build
```
