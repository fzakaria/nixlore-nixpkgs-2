From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling static node on aarch64-multiplatform errors with 'nodejs gyp: --disable-shared not found'
Date: Mon, 29 Aug 2022 01:34:29 +0000
Message-ID: <188743.c1229635777@nixpkgs.nixlore.dev>
In-Reply-To: <188743@nixpkgs.nixlore.dev>
References: <188743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188743#issuecomment-1229635777
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I removed the `--disable-shared` flags and got a different error under that:

```
:b pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.nodejs.overrideAttrs(o: { configureFlags = [ "--shared-libuv" "--shared-libuv-libpath=/nix/store/gvg9yfmgs3c4pnn8jf6np2m3cs4g804h-libuv-static-aarch64-unknown-linux-musl-1.44.2/lib" "--shared-openssl" "--shared-openssl-libpath=/nix/store/hvf53y329lwb1jlqi5pn43vdhjsg5fa8-openssl-static-aarch64-unknown-linux-musl-1.1.1q/lib" "--shared-zlib" "--shared-zlib-libpath=/nix/store/44r499hbn00hfiamhpvvd2dyacfkn0m9-zlib-static-aarch64-unknown-linux-musl-1.2.12/lib" "--with-intl=system-icu" "--without-dtrace" "--cross-compiling" "--without-intl" "--without-snapshot" "--dest-cpu=arm64" "--enable-static" ]; })
... snip ...
       > g++: error: unrecognized command-line option '-msign-return-address=all'
       > make[1]: *** [tools/v8_gypfiles/v8_libplatform.host.mk:151: /build/node-v18.8.0/out/Release/obj.host/v8_libplatform/deps/v8/src/libplatform/default-foreground-task-runner.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
... snip ...
```

With all the resistance I'm facing I have to ask if this is supposed to work and I'm doing something wrong, or this level of resistance is expected since it's not widely used yet.
