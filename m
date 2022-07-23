From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Sat, 23 Jul 2022 12:39:39 +0000
Message-ID: <182513.c1193119021@nixpkgs.nixlore.dev>
In-Reply-To: <182513@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#issuecomment-1193119021
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We will also need to run `ranlib` on `.a` files, otherwise static libraries don't work (I think it's not specific to `gcc`, `strip.sh` never seemed to handle it):
> 
> ```
> $ nix build --no-link -f. pkgsCross.mingw32.re2c
> >...-i686-w64-mingw32-binutils-2.38/bin/i686-w64-mingw32-ld: /nix/store/v21fgwkh4zqmbxvlsvw3qndwlaah05gm-i686-w64-mingw32-stage-final-gcc-13.0.0-lib/i686-w64-mingw32/lib/libstdc++.dll.a: error adding symbols: archive has no index; run ranlib to add one
> ```

Fixed with [setup-hooks/strip.sh: run RANLIB on static archives after stripping](https://github.com/NixOS/nixpkgs/pull/182513/commits/5a958db188803c800327fdabcd8f6663599bcbc3)
