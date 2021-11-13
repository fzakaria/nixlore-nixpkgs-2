From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Sat, 13 Nov 2021 11:54:11 +0000
Message-ID: <145459.c968056417@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-968056417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's you opinion on this? Should we keep `gccLibs` for `clangUseLLVM`, or drop it and let packages themselves to introduce if needed (like what I did currently)?

It makes more sense to drop the gcc stuff, because an `useLLVM` `stdenv` doesn't have them. If we are to expose `clangUseLLVM` it *should* behave like `pkgsLLVM.stdenv` as much as possible.

This whole annoyance brings me to consider whether we should be exposing `clangUseLLVM` at all: There is no way for packages to distinguish between `clangUseLLVM` (with compiler-rt) and `clangStdenv` (with libgcc), since it is only exposed via the platform at the moment (I guess we could expose some kind of runtime lib flag from the compiler in the future).

I think there may be a way to sidestep the whole issue for now: Do you know why `clangUseLLVM` was used in the first place? Does firefox *need* `compiler-rt` or is `libgcc` as rtlib also fine? Using an LLVM `stdenv` with `libgcc` and adding `lld` in may be easier than this dance here…
