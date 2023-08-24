From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 09:18:43 +0000
Message-ID: <251091.c1691320760@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691320760
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode the only thing I see different between `llvmPackages_15.libcxxabi` between the two commits is `-DCMAKE_EXE_LINKER_FLAGS=-nostdlib -DCMAKE_SHARED_LINKER_FLAGS=-nostdlib`, and not the `llvmPackages_15.libcxxabi.stdenv`.

What we ran with is:
```
] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) ||
                      (stdenv.hostPlatform.isDarwin && enableShared)) [
    # libcxxabi's CMake looks as though it treats -nostdlib++ as implying -nostdlib,
    # but that does not appear to be the case for example when building
    # pkgsLLVM.libcxxabi (which uses clangNoCompilerRtWithLibc).
    "-DCMAKE_EXE_LINKER_FLAGS=-nostdlib"
    "-DCMAKE_SHARED_LINKER_FLAGS=-nostdlib"
```

Where we pass these on darwin (only for shared).

I originally developed this for LLVM 16 (and included that I think with your input though I can't quickly find the reference) and then subsequently backported it to LLVM 15 per @RaitoBezarius's request to keep it up to date.

Is the condition wrong?

@deejayem if you're in a position to test, can you remove those two lines from pkgs/development/compilers/llvm/15/libcxxabi/default.nix so that those flags are not passed and retest?
