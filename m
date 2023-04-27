From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 27 Apr 2023 06:04:37 +0000
Message-ID: <209870.c1524788078@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1524788078
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 7553d0fe29801938bcb280bb324b579ef9016aea `stdenv: Nix-driven bootstrap of gcc` broke `gccgo12` build (now in `master`): https://hydra.nixos.org/log/mmaimfhaxbk8brq059gvbr22y5rqxqcs-gccgo-12.2.0.drv

```
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: warning: libgcc_s.so.1, needed by ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so, not found (try using -rpath or -rpath-link)
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: warning: libgcc_s.so.1, needed by ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so, not found (try using -rpath or -rpath-link)
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so: undefined reference to `_Unwind_RaiseException@GCC_3.0'
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so: undefined reference to `_Unwind_GetIPInfo@GCC_4.2.0'
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so: undefined reference to `_Unwind_GetTextRelBase@GCC_3.0'
```

Noticed when was working on `gcc13` update: https://github.com/NixOS/nixpkgs/pull/228388
