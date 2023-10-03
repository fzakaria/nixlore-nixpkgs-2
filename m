From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable tests on aarch64 musl
Date: Tue, 03 Oct 2023 19:26:35 +0000
Message-ID: <258689.c1745588212@nixpkgs.nixlore.dev>
In-Reply-To: <258689@nixpkgs.nixlore.dev>
References: <258689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258689#issuecomment-1745588212
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build --impure --expr "with import ./. { crossSystem = { config = \"x86_64-unknown-linux-musl\"; }; }; diffutils"`
fails too

```
FAIL: test-getopt-gnu
=====================
test-getopt.h:659: assertion 'optind == 2' failed
FAIL test-getopt-gnu (exit status: 134)
FAIL: test-getopt-posix
=======================
test-getopt.h:659: assertion 'optind == 2' failed
FAIL test-getopt-posix (exit status: 134)
SKIP: test-mbrtowc1.sh
======================
```

`pkgsMusl.diffutils` builds
