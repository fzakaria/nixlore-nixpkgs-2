From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 30 May 2021 06:38:33 +0000
Message-ID: <116274.c850950790@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-850950790
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked as of 2021-06-16

- [x] ~~`ed` failed to build~~
```ShellSession
shrinking RPATHs of ELF executables and libraries in /nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17
shrinking /nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17/bin/ed
gzipping man pages under /nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17/share/man/
strip is /nix/store/b8y61srrw1m2n87dr5snfaxy0rqgk6qy-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17/bin
patching script interpreter paths in /nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17
/nix/store/19n3pm10rr79445054shvid8m49mab43-ed-1.17/bin/red: interpreter directive changed from "#! /bin/sh" to "/nix/store/3xqkrab9zqpv91bw1xp8551sjk7qrc34-bash-4.4-p23/bin/sh"
thread 'main' panicked at 'Unable to parse date
Invalid day.', src/uu/touch/src/touch.rs:248:19
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
builder for '/nix/store/yh6a7878qfg3qqi24mk61jaax47y2jpa-ed-1.17.drv' failed with exit code 101
error: build of '/nix/store/yh6a7878qfg3qqi24mk61jaax47y2jpa-ed-1.17.drv' failed
```
- [x] `vim` failed to build
```ShellSession
these derivations will be built:
  /nix/store/7wna7whwryrrmsm6fpf02sqpsaw4jpv9-vim-8.2.2567.drv
building '/nix/store/7wna7whwryrrmsm6fpf02sqpsaw4jpv9-vim-8.2.2567.drv'...
unpacking sources
unpacking source archive /nix/store/dvh1x2m7gvp1iv5jjlvrf5ry5g3ay23k-source
cp: error: '/nix/store/dvh1x2m7gvp1iv5jjlvrf5ry5g3ay23k-source/src/normal.c' -> 'source/src/normal.c': Too many open files (os error 24)
do not know how to unpack source archive /nix/store/dvh1x2m7gvp1iv5jjlvrf5ry5g3ay23k-source
builder for '/nix/store/7wna7whwryrrmsm6fpf02sqpsaw4jpv9-vim-8.2.2567.drv' failed with exit code 1
error: build of '/nix/store/7wna7whwryrrmsm6fpf02sqpsaw4jpv9-vim-8.2.2567.drv' failed
```
Compiling other packages with the uutils-based stdenv:
- [x] vim (symlink converting fails)
- [x] coreutils-gnu (failed with `error: The argument '--symbolic' was provided more than once, but cannot be used multiple times`)
- [ ] tinycc (failed)
- [x] chez
- [x] pforth
- [x] nawk
- [x] gawk
- [x] guile
- [x] chicken (failed, unable to parse date)
- [x] miranda (``cp: '/nix/store/dl6ahdcycmw4yry2zpmslq7w7i2mdlvk-source/miralib/ex/box.m' -> 'source/miralib/ex/box.m': Permission denied (os error 13)``)
- [ ] rustc (``error: Found argument '--libdir' which wasn't expected, or isn't valid in this context``)
- [x] bash
- [x] dash
- [x] tmux
- [x] screen
- [x] go (failed, unable to parse date)
- [x] htop (``cp: '/nix/store/21zp1xfq78bp4rgvdlvd5r2d0rmmp55n-source/README' -> 'source/README': Permission denied (os error 13)``)
- [x] uutils-coreutils
- [x] fish
- [ ] ghc  (``mkdir: ./utils/ghc-cabal/dist/build/tmp//.: No such file or directory (os error 2)``)
- [ ] openjdk (error: cannot find symbol)
- [x] julia (failed, failing test in LinearAlgebra/triangular)
- [x] tcl (failed, `ln: error: No such file or directory (os error 2)`)
- [x] sbcl (failed, unable to parse date)
- [x] emacs (failed, unable to parse date)
- [x] binutils-unwrapped
- [x] the-powder-toy
- [x] gnumake
- [x] cmake
- [x] ripgrep
- [x] gnupg
- [ ] git (test failure)
