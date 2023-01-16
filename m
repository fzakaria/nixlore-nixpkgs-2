From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc11
Date: Mon, 16 Jan 2023 02:14:12 +0000
Message-ID: <211007.c1383365374@nixpkgs.nixlore.dev>
In-Reply-To: <211007@nixpkgs.nixlore.dev>
References: <211007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211007#issuecomment-1383365374
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`icu` fails to build still, with a different error granted, but it's about the same symbol:

```
g++ -O2 -W -Wall -pedantic -Wpointer-arith -Wwrite-strings -Wno-long-long -std=c++11     -o ../../bin/makeconv gencnvex.o genmbcs.o makeconv.o ucnvstat.o -L../../lib -licutu -L../../lib -licui18n -L../../lib -licuuc -L../../stubdata -licudata -lpthread -lm  
/nix/store/dgbbnlsmwx9vbk43adypvc4dqylfag9n-binutils-2.39/bin/ld: ../../bin/makeconv: hidden symbol `__aarch64_ldadd4_acq_rel' in /nix/store/ihjgrb8nbdi885sm042bfpvh269vd6m3-gcc-11.3.0/lib/gcc/aarch64-unknown-linux-gnu/11.3.0/libgcc.a(ldadd_4_4.o) is referenced by DSO
/nix/store/dgbbnlsmwx9vbk43adypvc4dqylfag9n-binutils-2.39/bin/ld: final link failed: bad value
collect2: error: ld returned 1 exit status
```

`dejagnu` is fine though
