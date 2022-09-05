From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 14:32:34 +0000
Message-ID: <189582.c1237130558@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1237130558
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think timestamps are even a consideration to the current Makefile w/r/t the `cp`, here's a log where i removed the `preCheck` and added abunch of additional `echo "Make #*"`s and `make`s after the main build. As you can see, it always runs the `cp`.
```
Make #4
make  all-recursive

[make stuff]

Making all in src
make[2]: Entering directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'

[make stuff]

Make #5
make  all-recursive

[make stuff]

Making all in src
make[2]: Entering directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'

[make stuff]

Make #6
make  all-recursive

[make stuff]

Making all in src
make[2]: Entering directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'

[make stuff]

running tests
check flags: -j12 -l12 SHELL=/nix/store/db7n4xkfng8y4c3klp6bjppaws3rphq6-bash-5.1-p16/bin/bash VERBOSE=y check
make  all-recursive

[make stuff]

Making all in src
make[2]: Entering directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/src'

[make stuff]

touch .built-subdirs
output=/var/folders/d5/pfw86dn93qddkrsqqskfx10m0000gn/T/selfcheck-XXXXXX.pdf.CpVZjmFD
trap 'rm -f ' EXIT HUP TERM
echo "<sile>foo</sile>" | ./sile -o  -
/nix/store/b22nd1q0d73b9nfybv7k5ahqvq98xz5a-poppler-utils-22.08.0/bin/pdfinfo  | /nix/store/jdvpk1v5a1bbzfjm510b97p0bh7vnc5q-gnugrep-3.7/bin/grep "SILE v0.14.1"
SILE v0.14.1 (Lua 5.3)
/nix/store/5kjz4r98hwhlijr8z1rssr26wh04ywp9-lua-5.3.6/bin/lua: error loading module 'justenoughlibtexpdf' from file './justenoughlibtexpdf.so':
        dlopen(./justenoughlibtexpdf.so, 6): Library not loaded: /nix/store/n50ba504727qq38rck880ggkkzji4y2b-sile-0.14.1/lib/libtexpdf.0.dylib
  Referenced from: /private/tmp/nix-build-sile-0.14.1.drv-0/sile-0.14.1/justenoughlibtexpdf.so
  Reason: image not found
```
https://github.com/sile-typesetter/sile/blob/a88575e416e20cfda46405dec7a8ac2c3b638188/src/Makefile.am#L64-L65

I don't really deal with plain Makefiles and don't know how exactly to write this to affect all libs, but wouldn't this need to look smth like
```make
../justenoughlibtexpdf.@SHARED_LIB_EXT@: .libs/justenoughlibtexpdf.@SHARED_LIB_EXT@
	cp .libs/justenoughlibtexpdf.@SHARED_LIB_EXT@ ../
```
for Make to care about timestamps?
