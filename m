From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Sun, 16 Jul 2023 22:03:01 +0000
Message-ID: <243642.c1637199783@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1637199783
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The library should be stripped.

Are you sure about that?  The binaries on Hydra all have unstripped `libgcc_so.s.1`.  None of them have any requisites (`nix-store -qR`).

From a NixOS machine:

```
/nix/store/cgg24gknm4gvkzhmvrb7f0sjw87495y6-bootstrap-tools/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/dsn6vl7x1hbn1akgpxync19gpx2dzy8w-bootstrap-tools/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/rkxyrpry5lrr5025ikm92s9j7dmnn1nq-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/hk4753fvc77v58j7sw5s4cssc09kkca1-bootstrap-tools/lib/libgcc_s.so.1: ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/nix/store/75337xkp60w4y14dixb7g21j1f82v7b5-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/s36ahabi6s6wdxv71yd6ys4vkma1mb74-gcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/npi0z44ym386livv6pnc10a6dlk9ins9-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/nix/store/j1lh75a92bvqc6mac446ss5x21lyhv9b-xgcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```

I think the problem here isn't stripping, it's that your outpath has requisites that it shouldn't.  This appears to be specific to your setup and/or `arm7l-hf`.  I'm building that now, but it'll take a while to catch up.
