From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Fri, 26 Aug 2022 00:03:15 +0000
Message-ID: <177129.c1227870198@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-1227870198
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also gettting a problem related to this when trying to cross compile `elm` after working around my initial issues:
```
$ nix-build '<nixpkgs>' -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm 
# .. snip ..
Node.js configure: Found Python 3.10.5...
Usage: configure [options]

configure: error: no such option: --disable-shared <<<<<<<<------------------------------------------------
error: builder for '/nix/store/f342pp045fpq22lifvzdsg3va6myf22q-nodejs-static-aarch64-unknown-linux-musl-14.19.3.drv' failed with exit code 2;
       last 10 log lines:
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./deps/cares/config.guess
       > configuring
       > fixing libtool script ./deps/cares/ltmain.sh
       > ./deps/cares/configure
       > configure flags: --prefix=/nix/store/chbmd02dsg1704s4r57md0kza8zi6c6f-nodejs-static-aarch64-unknown-linux-musl-14.19.3 --shared-libuv --shared-libuv-libpath=/nix/store/3crq5kb39ydvbk1fw8zryvxhdznjfyx7-libuv-static-aarch64-unknown-linux-musl-1.44.1/lib --shared-openssl --shared-openssl-libpath=/nix/store/sq9f92bs1y9y2z9rjzs10y1s6ljjhshb-openssl-static-aarch64-unknown-linux-musl-1.1.1p/lib --shared-zlib --shared-zlib-libpath=/nix/store/8wh0syl71qdpzm6syr3sm91lggasapb2-zlib-static-aarch64-unknown-linux-musl-1.2.12/lib --with-intl=system-icu --without-dtrace --cross-compiling --without-intl --without-snapshot --dest-cpu=arm64 --enable-static --disable-shared --disable-shared
       > Node.js configure: Found Python 3.10.5...
       > Usage: configure [options]
       >
       > configure: error: no such option: --disable-shared
       For full logs, run 'nix log /nix/store/f342pp045fpq22lifvzdsg3va6myf22q-nodejs-static-aarch64-unknown-linux-musl-14.19.3.drv'.
error: 1 dependencies of derivation '/nix/store/sdrwvgqbl23d4v3ibqcfim95kvbijp8a-elm-static-aarch64-unknown-linux-musl-0.19.1.drv' failed to build

```
