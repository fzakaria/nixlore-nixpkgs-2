From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.10.1 -> 0.10.2
Date: Wed, 03 Nov 2021 21:51:40 +0000
Message-ID: <144537.c960161560@nixpkgs.nixlore.dev>
In-Reply-To: <144537@nixpkgs.nixlore.dev>
References: <144537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144537#issuecomment-960161560
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me bacause of mrkd it looks like:
` $ nixpkgs-review pr 144537`
```
builder for '/nix/store/dkivy7sslkc5rr1yb63df6hq25xk3lmz-clightning-0.10.2.drv' failed with exit code 2; last 10 log lines:
  printgen wire/peer_printgen.c
  tools/generate-wire.py --page impl tools/test/test_gen.h test_type < tools/test/test_cases > tools/test/test_gen.c.tmp.c
  printgen wire/channel_type_printgen.c
  echo '#include "test_gen.h"' > tools/test/print_gen.c
  tools/generate-wire.py -P --page impl tools/test/print_gen.h test_type < tools/test/test_cases >> tools/test/print_gen.c
  mrkd doc/lightning-cli.1.md
  /nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash: line 1: mrkd: command not found
  make: *** [doc/Makefile:107: doc/lightning-cli.1] Error 127
  make: *** Waiting for unfinished jobs....
  rm tools/test/test_gen.c.tmp.c
cannot build derivation '/nix/store/g70vq1w5cmfcv9hds2i0qxj0bf7lzds5-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g70vq1w5cmfcv9hds2i0qxj0bf7lzds5-review-shell.drv' failed
```
