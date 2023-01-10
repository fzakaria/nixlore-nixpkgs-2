From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Tue, 10 Jan 2023 23:17:58 +0000
Message-ID: <207478.c1378021841@nixpkgs.nixlore.dev>
In-Reply-To: <207478@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#issuecomment-1378021841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has also broken the x86_64-unknown-linux-musl stdenv:

```
/nix/store/s22ypd6p0wm9ywhd94fxirvq4bs93d7a-binutils-2.39/bin/ld: /nix/store/llc6m8bn9vw8y3a4smq70ni6iq752qk4-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
/nix/store/s22ypd6p0wm9ywhd94fxirvq4bs93d7a-binutils-2.39/bin/ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:687: gawk] Error 1
make[2]: Leaving directory '/build/gawk-5.2.1'
make[1]: *** [Makefile:808: all-recursive] Error 1
make[1]: Leaving directory '/build/gawk-5.2.1'
make: *** [Makefile:588: all] Error 2
```
