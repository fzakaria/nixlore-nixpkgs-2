From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 09:13:07 +0000
Message-ID: <140774.c1007920600@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1007920600
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @sternenseemann Indeed, you are correct. I've just checked on my x86_darwin system and there is a reference from `out` -> `bin` but no reference from `bin` -> `out`, so it looks as though the `ghcid` binary is the problem. I've uploaded it here for other people to take a look at, but I'll see if I can figure out where the reference is coming from. The bad references can be seen with `strings ghcid | grep wihaahmwj1hksyf1`.
> > [ghcid-bin-aarch64-darwin.tar.gz](https://github.com/NixOS/nixpkgs/files/7653551/ghcid-bin-aarch64-darwin.tar.gz)
> > Update: After throwing the binary into ghidra to see where the referencies are coming from , it looks as though they are values of the haskell functions: `getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir`:
> > https://user-images.githubusercontent.com/222664/144703190-245b3554-4424-49dd-893c-cd634769a67d.png
> > These symbols don't exist in the `x86_64-darwin` binary.
>
> cc @angerman is this a bug in GHC dead tree elimination for arm/darwin?

I don't know what's generating `_bytes` suffixes. But the LLVM backend *on darwin* does *not* have dead code elimination. It's imply can't as darwins dead code elimination is done through the `.sections_via_symbols` directive. However we can't get LLVM to emit proper code to retain prefix data, which we use due to Tables Next To Code in GHC. This is one of the mismatches between what GHC needs and what LLVM provides. We could probably try to fix this up by hand-injecting extra symbols to tie prefix data to their functions, but mangling assembly is bad enough and now starting to do this across multiple architectures is even worse.

So yes, this *will* get better with the aarch64 NCG, but it's a generic issue on darwin if you use the LLVM codegen. The x86_64-darwin LLVM codegen will have the same issue.
