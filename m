From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 04 Feb 2021 03:05:12 +0000
Message-ID: <105026.c772991999@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-772991999
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Apple's clang does something that prevents duplicate symbol warnings. One example is `mandoc`:

```
duplicate symbol '_dummy' in:
    compat_err.o
    compat_getline.o
duplicate symbol '_dummy' in:
    compat_err.o
    compat_progname.o
duplicate symbol '_dummy' in:
    compat_err.o
    compat_stringlist.o
ld: 3 duplicate symbols for architecture arm64
```

The issue above doesn't happen with Apple's toolchain, but happens with Nix. I've tried copying flags from `clang -v` output of Apple's toolchain, but it didn't do the trick.

Is the plan to deal with this by upgrading every derivation to a version that doesn't have the duplicate symbol issue?

I also noticed that Nix targets `apple-a7` (released in 2013, the first aarch64 SoC from Apple), while Apple targets `vortex`, `+v8.3a` and a whole bunch of extensions. I don't see `vortex` in upstream LLVM, only in Apple's fork:

* https://github.com/apple/llvm-project/blob/fb5dbcd4e156/llvm/include/llvm/Support/AArch64TargetParser.def#L178-L179

Given that there are no macs on older aarch64, it may be good to target the same set of extensions from the start.
