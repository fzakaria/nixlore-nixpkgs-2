From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 13:30:15 +0000
Message-ID: <189582.c1237033918@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1237033918
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like CI shows, it just gets copied over.
```
  CCLD     justenoughicu.la
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..

[make stuff]

buildPhase completed in 44 seconds
running tests
check flags: -j1 -l1 SHELL=/nix/store/0mla8zh94c2a15vkzllb20saml52149p-bash-5.1-p16/bin/bash VERBOSE=y check

[make stuff]

Making all in src
make[2]: Entering directory '/private/tmp/nix-build-sile-0.14.3.drv-0/sile-0.14.3/src'
cp .libs/justenoughharfbuzz.so .libs/justenoughfontconfig.so  .libs/justenoughlibtexpdf.so .libs/fontmetrics.so .libs/svg.so .libs/justenoughicu.so ..
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.14.3.drv-0/sile-0.14.3/src'

[make stuff]

touch .built-subdirs
output=$(mktemp -t selfcheck-XXXXXX.pdf)
trap 'rm -f $output' EXIT HUP TERM
echo "<sile>foo</sile>" | ./sile -o $output -
/nix/store/1107b378q1cibxsx1m0i702495vc0qwh-poppler-utils-22.08.0/bin/pdfinfo $output | /nix/store/bxdsvykpcnh23a7f4dh5qgsks17ry4jl-gnugrep-3.7/bin/grep "SILE v0.14.3"
SILE v0.14.3 (Lua 5.3)
/nix/store/g7hazgag5h28hf8knkz2diyipriqnfig-lua-5.3.6/bin/lua: error loading module 'justenoughlibtexpdf' from file './justenoughlibtexpdf.so':
        dlopen(./justenoughlibtexpdf.so, 0x0006): Library not loaded: /nix/store/jrvw6l8z3kgbw05f0w1x98hl2279fj5i-sile-0.14.3/lib/libtexpdf.0.dylib
  Referenced from: /private/tmp/nix-build-sile-0.14.3.drv-0/sile-0.14.3/justenoughlibtexpdf.so
  Reason: tried: '/nix/store/jrvw6l8z3kgbw05f0w1x98hl2279fj5i-sile-0.14.3/lib/libtexpdf.0.dylib' (no such file), '/usr/local/lib/libtexpdf.0.dylib' (no such file), '/usr/lib/libtexpdf.0.dylib' (no such file)
```
That's why I tried to modify the library in the location where it gets copied from.
