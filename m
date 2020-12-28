From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 28 Dec 2020 12:11:52 +0000
Message-ID: <89793.c751692132@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-751692132
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several aarch64 builds fail with `is referenced by DSO` followed by `bin/ld: final link failed: bad value`
```
ar: `u' modifier ignored since `D' is the default (see `U')
  CXXLD    libprotoc.la
libtool: warning: '/nix/store/spps8qis3wmbr5051g64l1lzv82d7zsc-gcc-10.2.0-lib/lib/libstdc++.la' seems to be moved
ar: `u' modifier ignored since `D' is the default (see `U')
  CXXLD    protoc
/nix/store/d3a24znms2blwv2fvqcrmrhwqq08f425-binutils-2.34/bin/ld: .libs/protoc: hidden symbol `__aarch64_cas8_rel' in /nix/store/9zvbxwpzfp9k6xl9px67y0l2m8xy2d1w-gcc-10.2.0/lib/gcc/aarch64-unknown-linux-gnu/10.2.0/libgcc.a(cas_8_3.o) is referenced by DSO
/nix/store/d3a24znms2blwv2fvqcrmrhwqq08f425-binutils-2.34/bin/ld: final link failed: bad value
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:3892: protoc] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:1874: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1781: all] Error 2
builder for '/nix/store/cl5fmbdqxnkvmfw21s5wwz2lrqpc72lq-protobuf-3.14.0.drv' failed with exit code 2
```
