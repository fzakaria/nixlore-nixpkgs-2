From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 17:12:28 +0000
Message-ID: <237780.c1591681927@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1591681927
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you know by chance if it was explicitly fixed in newer gcc versions?
> 
> I don't. I suppose I could possibly bisect and find out, but I don't know how bisectable GCC is.

Aha, no problem. I can look at it as well.

> > My worry is that nixpkgs might not build correctly gcc versions different from the default attribute (and thus update to gcc-13 might expose the same failure).
> 
> I don't undersand what you mean here. I tested all other GCC versions for the same MIPS doubles, and I regularly test builds for all other Linux architectures in `lib.systems.doubles`.

Aha. My minor worry was that `buildPackages.gcc13`  is not exactly equivalent to `buildPackages.gcc` (when default is gcc=13). My apologies for the confusion.

> > While at it: which attribute do you build (if we have one in `nixpkgs`)? Looking at `lib/examples` all `mips64*` ones have `gnuabi*` suffix.
> 
> ```
> nix-build -A buildPackages.gcc12 --argstr crossSystem mips64-linux
> ```

Thank you! Did not know you can do it that way :) I tried a few `pkgsCross.*.stdenv.cc` variants and failed. With your command I see the following `libsanitizer` failure clashing on `stat64` definition:

```
In file included from /nix/store/hb8458w3wgpqp9kcbshv2zvhvjjkij0b-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/bits/stat.h:25,
                 from /nix/store/hb8458w3wgpqp9kcbshv2zvhvjjkij0b-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/fcntl.h:78,
                 from ../../../../gcc-12.3.0/libsanitizer/sanitizer_common/sanitizer_linux.cpp:55:
/nix/store/hb8458w3wgpqp9kcbshv2zvhvjjkij0b-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/bits/struct_stat.h:190:8: error: redefinition of 'struct stat64'
  190 | struct stat64
      |        ^~~~~~
```

Is it the same thing you observe? That one should be easy to track down in `gcc/master`.
