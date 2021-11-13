From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Sat, 13 Nov 2021 13:06:04 +0000
Message-ID: <145459.c968065391@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-968065391
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there may be a way to sidestep the whole issue for now: Do you know why clangUseLLVM was used in the first place?

It was introduced for LTO support and used to be `lldClang` in #99922, and changed to `clangUseLLVM` later.

> Does firefox need compiler-rt or is libgcc as rtlib also fine? Using an LLVM stdenv with libgcc and adding lld in may be easier than this dance here…

I'm not sure if `compiler-rt` is requied. But note that `llvmPackages*.stdenv` uses non-LLVM bintools, (Yeah, another hidden difference :disappointed: ) but `firefox` expecting `llvm-ar` and friends when LTO is enabled.
I tried to build with `llvmPackages_13.stdenv` and `llvmPackages_13.{lld,bintools}` in `nativeBuildInputs` but with no luck. It somehow tries to use `AR=/path/to/non-llvm-bintools/llvm-ar` and of course it doesn't exist.
