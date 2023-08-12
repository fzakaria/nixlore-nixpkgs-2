From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sat, 12 Aug 2023 19:21:11 +0000
Message-ID: <248456.c1676064130@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-1676064130
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not appear to build on darwin, please mark it as [broken](https://nixos.org/manual/nixpkgs/stable/index.html#var-meta-broken) (or fix it)

I tried testing it on my apple silicon MacBook and I couldn't get past trying to get the build to use clang > 11. No matter what hax I tried it kept wanting to use `clang-11`, which is far too old to compile the project (it actually crashes the compiler). I was able to force it to use one of the llvmPackages_16 derivations, but then the compile couldn't find the Apple SDK $SYSROOT or something, `<assert.h>` was not found.

Either way, adding
```
    substituteInPlace CMakeLists.txt \
      --replace "if (APPLE)" "if (FALSE)"
```
let the CMake configure, so I'll add that and see if it fixes the CI? If that fails I'll mark it as broken :\
