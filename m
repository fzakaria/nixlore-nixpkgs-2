From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 19 Sep 2020 09:09:13 +0000
Message-ID: <97407.c695188228@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-695188228
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get segfaults with that patch:

```
builder for '/nix/store/h1rf84jdgm54cwgawahbfd7irhk3sw43-happy-1.19.12.drv' failed with exit code 139; last 10 log lines:
  building
  /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg)
  /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../terminfo-0.4.1.2/libHSterminfo-0.4.1.2-ghc8.6.5.so)
  Preprocessing executable 'happy' for happy-1.19.12..
  Building executable 'happy' for happy-1.19.12..
  /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../haskeline-0.7.4.3/libHShaskeline-0.7.4.3-ghc8.6.5.so)
  /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../ghc-8.6.5/libHSghc-8.6.5-ghc8.6.5.so)
  /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/9p5l3zcw3kgrhpx293z3yflpwlnfpd45-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../terminfo-0.4.1.2/libHSterminfo-0.4.1.2-ghc8.6.5.so)
  [ 1 of 19] Compiling AbsSyn           ( src/AbsSyn.lhs, dist/build/happy/happy-tmp/AbsSyn.o )
  /nix/store/k832pghqg9z887j8py47ddhwzrn4yj1f-stdenv-linux/setup: line 1302:   249 Segmentation fault      (core dumped) ./Setup build

```
