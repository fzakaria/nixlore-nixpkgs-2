From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.2.9 -> 2.3.0
Date: Sun, 24 Oct 2021 23:14:40 +0000
Message-ID: <141695.c950412873@nixpkgs.nixlore.dev>
In-Reply-To: <141695@nixpkgs.nixlore.dev>
References: <141695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141695#issuecomment-950412873
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141695` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gensio
```
building '/nix/store/3m4b8pya0jpf04r838c17rf77lki1mc0-gensio-2.3.0.drv'...
builder for '/nix/store/3m4b8pya0jpf04r838c17rf77lki1mc0-gensio-2.3.0.drv' failed with exit code 2; last 10 log lines:
                                                ^
  gensio_osops.c:1728:21: error: use of undeclared identifier 'TIOCINQ'
              rv = ioctl(fd, TIOCINQ, &count);
                             ^
  2 warnings and 1 error generated.
  make[2]: *** [Makefile:650: gensio_osops.lo] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-gensio-2.3.0.drv-0/source/lib'
  make[1]: *** [Makefile:479: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-gensio-2.3.0.drv-0/source'
  make: *** [Makefile:411: all] Error 2
```
I think we will need to apply https://github.com/cminyard/gensio/commit/8f55e8a027fbda192989a333562e75ec5cbf1d99
