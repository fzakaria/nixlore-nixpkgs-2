From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgsCross.wasi32.haskell.compiler.{ghcHEAD,ghc961}: new wasm backend
Date: Wed, 05 Jul 2023 23:32:33 +0000
Message-ID: <225000.c1622683134@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000#issuecomment-1622683134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress report: A first step is done with https://github.com/NixOS/nixpkgs/pull/241739 which updates LLVM and wasilibc which are both a requisite for building GHC's wasm backend in nixpkgs. This doesn't get allow us to build GHC yet, though:

* GHC *requires custom patches* for wasi-libc that are not particularly well documented, but integral to how GHC's rts achieves its normal behavior under the strange memory conditions of WASM: <https://gitlab.haskell.org/ghc/ghc/-/blob/53ed21c5d142961848f4b24fa8d5f45d500b9494/rts/wasm/OSMem.c#L1-49>
* Additionally, GHC upstream has custom patches for LLVM and wasi-libc, among other things injecting `mimalloc` into wasi-sdk's LLVM build. I'm not certain if or how required these are—this is made more difficult by the fact that nixpkgs doesn't rely on wasi-sdk at all.
* Building a WASM GHC also requires to apply patches *to GHC*: <https://gitlab.haskell.org/ghc/ghc/-/blob/cc25d52e0f65d54c052908c7d91d5946342ab88a/.gitlab-ci.yml#L816-821>
* It also requires a custom libffi with a very crude build system that luckily was easy enough to package.

All of this leads me to conclude that the WASM backend is a technology preview in a *very different* sense to the JS backend. Consequently, I'm quite unenthusiastic about packaging this at the moment, since there is not really a clean way to do so. We'd need something akin to a `pkgsCross.wasi32-ghc` with a lot of weird patches—I'd rather wait for GHC upstream finding more permanent solutions or getting their changes into an upstreamable shape (i.e. I get the impression that the changes made for GHC's benefit would break other code).
