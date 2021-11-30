From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Tue, 30 Nov 2021 22:17:43 +0000
Message-ID: <142901.c983070196@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-983070196
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there such a "linker of platform". Linkers are independent from platform. They are details of building process.

Arguably you could also say this about the compiler or the toolchain in general, but it makes sense in the context of a package set generally.

> Using ld.bfd in LLVM stdenv is so surprising and troublesome since we'd expect LLVM stdenv uses LLVM toolchains.

I'm also a bit torn on this one, maybe `llvmPackages.stdenv` should always use LLD. Then again, it does work fine for C and I think it should work fine in general on darwin with `cctools`?!
