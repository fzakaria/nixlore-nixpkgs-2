From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep-base pulls in clang, llvm-lib and a bunch of -dev deps
Date: Wed, 21 Dec 2022 20:42:49 +0000
Message-ID: <117208.c1362070140@nixpkgs.nixlore.dev>
In-Reply-To: <117208@nixpkgs.nixlore.dev>
References: <117208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117208#issuecomment-1362070140
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to report the same bug; the `bookworm` application also pulls in unnecessary stuff via `unar` and `gnustep-base`:

```
~ $ nix-shell -p bookworm
these 18 paths will be fetched (112.47 MiB download, 936.21 MiB unpacked):
  /nix/store/3d840q2r6y0z4w6ppgzx2nr0lcbf5sbx-clang-11.1.0-lib
  /nix/store/4c3lhbsxh5q967c2l9876pch1vmrcbgc-gnutls-3.7.3-dev
  /nix/store/4y3vvwg7q2rhgc5s849bwy5vxanv0vfd-compiler-rt-libc-11.1.0-dev
  /nix/store/5ja84n7wcff8yyg2xg4wir01qnw5cwi3-granite-6.2.0
  /nix/store/az8x9aivmzhpvcmpybqvqchm2i9x23gk-libiberty-11.3.0
  /nix/store/c611wl188023gb39mspif6p1n41h8f74-llvm-11.1.0-lib
  /nix/store/dms92xpis2ycmksmi3qnp5zpxsx57w0i-libiberty-11.3.0-dev
  /nix/store/dxn46dlsh120mawabynjds6f19z1nq3c-compiler-rt-libc-11.1.0
  /nix/store/fm5sa8d737v5js4w8hbkwf58irbpibid-clang-wrapper-11.1.0
  /nix/store/gq1qfm0x1jnzx73bk9gfl2mr4lxwp9fw-clang-11.1.0
  /nix/store/ibv96x4fcdq5ahmrns62jzkz0mbw5vv6-unar-1.10.7
  /nix/store/msixq06njw6f26sx2vwxhllgcs6jc223-gnustep-base-1.28.0
  /nix/store/n9d9kr1s2c8529lybx093crkhpwb2lrz-libobjc2-1.9
  /nix/store/q4g3azwf63zkgxch2fjpmg1k1pnfk8w1-nettle-3.7.3-dev
  /nix/store/qq3jfg43lrfrphczd1wagca4qzm3vp6b-gnustep-make-2.9.0
  /nix/store/wffqmv2293iylwpcyvqlbr99bsbp0flz-gnutls-3.7.3-bin
  /nix/store/yyjj126mvgkcdh7akain9xk98sqrd7l2-html2text-1.3.2a
  /nix/store/zmpj991x7kcfk3c6j10gglfd6g38yf9j-bookworm-unstable-2022-01-09
~ $ nix why-depends /nix/store/zmpj991x7kcfk3c6j10gglfd6g38yf9j-bookworm-unstable-2022-01-09 /nix/store/qq3jfg43lrfrphczd1wagca4qzm3vp6b-gnustep-make-2.9.0
/nix/store/zmpj991x7kcfk3c6j10gglfd6g38yf9j-bookworm-unstable-2022-01-09
└───/nix/store/ibv96x4fcdq5ahmrns62jzkz0mbw5vv6-unar-1.10.7
    └───/nix/store/msixq06njw6f26sx2vwxhllgcs6jc223-gnustep-base-1.28.0
        └───/nix/store/qq3jfg43lrfrphczd1wagca4qzm3vp6b-gnustep-make-2.9.0
```
