From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 18:54:33 +0000
Message-ID: <194634.rc999829893@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.386aba311517@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.386aba311517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    ./X86-support-extension.patch # Add support for i486 i586 i686 by reusing i386 config
> +    ./gnu-install-dirs.patch
> +    # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
> +    # extra `/`.
> +    ./normalize-var.patch
> +  ] # Prevent a compilation error on darwin
> +    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
> +    ++ lib.optional stdenv.hostPlatform.isAarch32 ./armv7l.patch

This patch is not applying and not needed:

```
compiler-rt-libc> unpacking sources
compiler-rt-libc> unpacking source archive /nix/store/nrg5h6yf18wfvllg9qywnhw98gay3ill-compiler-rt-src-15.0.2
compiler-rt-libc> source root is compiler-rt-src-15.0.2/compiler-rt
compiler-rt-libc> patching sources
compiler-rt-libc> applying patch /nix/store/qvyl9jgm1a1mlix44qbsgrd1ipwciamk-X86-support-extension.patch
compiler-rt-libc> patching file lib/builtins/CMakeLists.txt
compiler-rt-libc> Hunk #1 succeeded at 355 (offset 7 lines).
compiler-rt-libc> Hunk #2 succeeded at 735 with fuzz 2 (offset 8 lines).
compiler-rt-libc> applying patch /nix/store/8z4wq03gvjdyvpldnrl7x1sy14qfk1pk-gnu-install-dirs.patch
compiler-rt-libc> patching file cmake/base-config-ix.cmake
compiler-rt-libc> applying patch /nix/store/x0137mdpq76zfp2xvn3ncawys2g4c93i-normalize-var.patch
compiler-rt-libc> patching file cmake/Modules/CompilerRTUtils.cmake
compiler-rt-libc> Hunk #1 succeeded at 392 with fuzz 2 (offset 90 lines).
compiler-rt-libc> applying patch /nix/store/jd7mnr62kxgks1rwnrrfg22vwnggkpxf-armv7l.patch
compiler-rt-libc> patching file cmake/builtin-config-ix.cmake
compiler-rt-libc> Hunk #1 FAILED at 24.
compiler-rt-libc> 1 out of 1 hunk FAILED -- saving rejects to file cmake/builtin-config-ix.cmake.rej
compiler-rt-libc> patching file lib/builtins/CMakeLists.txt
compiler-rt-libc> Hunk #1 succeeded at 569 with fuzz 2 (offset 95 lines).
compiler-rt-libc> Hunk #2 FAILED at 596.
compiler-rt-libc> 1 out of 2 hunks FAILED -- saving rejects to file lib/builtins/CMakeLists.txt.rej
```
