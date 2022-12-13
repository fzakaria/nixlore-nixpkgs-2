From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Tue, 13 Dec 2022 08:08:56 +0000
Message-ID: <201485.c1347900358@nixpkgs.nixlore.dev>
In-Reply-To: <201485@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#issuecomment-1347900358
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisected a broken `llvm_14` on aarch64-linux to [7496574](https://github.com/NixOS/nixpkgs/commit/74965741696bf79fd67501a55b1b60683c2b5d62).
> 
> In [hydra.nixos.org/build/201827173](https://hydra.nixos.org/build/201827173) it fails >80 tests.

It fails all the gold tests. Which is caused by:
```
/nix/store/cwivsnh1p591x7yydynrz0xc1zcq54p3-binutils-2.39/bin/ld.gold: error: /build/llvm-src-14.0.6/llvm/build/lib/LLVMgold.so: could not load plugin library: /nix/store/kyrb20x8ldfhih953ffd8yba42qfb5xy-gcc-9.5.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /build/llvm-src-14.0.6/llvm/build/lib/libLLVM-14.so)
```
Would it be feasible to disable the gold linker plugin on this platform?
