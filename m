From: "GrafBlutwurst" <GrafBlutwurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: Fix check
Date: Fri, 26 Feb 2021 17:41:14 +0000
Message-ID: <114474.c786792608@nixpkgs.nixlore.dev>
In-Reply-To: <114474@nixpkgs.nixlore.dev>
References: <114474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114474#issuecomment-786792608
X-GitHub-Login: GrafBlutwurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
these derivations will be built:
  /nix/store/d0dcnycw0q2014hlwygwhkwbknc4bl4j-sbt-1.4.7.drv
building '/nix/store/d0dcnycw0q2014hlwygwhkwbknc4bl4j-sbt-1.4.7.drv'...
unpacking sources
unpacking source archive /nix/store/1g5qdvbg7wycy418vxa661jnqijqqg66-sbt-1.4.7.tgz
source root is sbt
setting SOURCE_DATE_EPOCH to timestamp 1612072156 of file sbt/conf/sbtopts
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7
shrinking /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7/share/sbt/bin/sbtn-x86_64-pc-linux
strip is /nix/store/9f8y44vmjnwdjvzlff0gm3f3g6ycyyqy-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7/bin
patching script interpreter paths in /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7
/nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7/share/sbt/bin/sbt: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/yyy7wr7r9jwjjqkr1yn643g3wzv010zd-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-sbt-1.4.7.drv-0/ in /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/mzvkfgsi8kmmlp12mx70jffqha3bx6aj-sbt-1.4.7/share/sbt/bin/sbtn-x86_64-pc-linux
  libz.so.1 -> found: /nix/store/7bgshg2z70fpcc7adxfag1lgf45yamxh-zlib-1.2.11/lib/libz.so.1
setting RPATH to: /nix/store/7bgshg2z70fpcc7adxfag1lgf45yamxh-zlib-1.2.11/lib
running install tests
builder for '/nix/store/d0dcnycw0q2014hlwygwhkwbknc4bl4j-sbt-1.4.7.drv' failed with exit code 1
error: build of '/nix/store/d0dcnycw0q2014hlwygwhkwbknc4bl4j-sbt-1.4.7.drv' failed
```

This is the full output i get. I also checked with `--debug` but couldn't find an obvious error. I also tried overriding java with both 8 and 11 versions but to no avail
