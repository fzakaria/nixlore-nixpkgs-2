From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` build fails on aarch64-darwin
Date: Thu, 30 Dec 2021 11:45:18 +0000
Message-ID: <152056.c1002993714@nixpkgs.nixlore.dev>
In-Reply-To: <152056@nixpkgs.nixlore.dev>
References: <152056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152056#issuecomment-1002993714
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `all-packages.nix`:

```
17291   jemalloc = callPackage ../development/libraries/jemalloc {
17292     # tests fail with LLVM 11+
17293     # https://github.com/jemalloc/jemalloc/issues/2091
17294     stdenv = if stdenv.cc.isClang then llvmPackages_10.stdenv else stdenv;
17295   };
```


LLVM 10.x is not compatible with aarch64-darwin and we can't use LLVM 11.x or later because of this upstream bug.

So this issue is blocked until the upstream fixes https://github.com/jemalloc/jemalloc/issues/2091
