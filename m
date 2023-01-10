From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Tue, 10 Jan 2023 17:38:48 +0000
Message-ID: <194634.rc1066091023@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999829893@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999829893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1066091023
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

This patch is still broken:
```
error: builder for '/nix/store/vq6bg0vldgfkvz8jsxakc8icnww7vav6-compiler-rt-libc-15.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > patching file cmake/Modules/CompilerRTUtils.cmake
       > Hunk #1 succeeded at 392 with fuzz 2 (offset 90 lines).
       > applying patch /nix/store/jd7mnr62kxgks1rwnrrfg22vwnggkpxf-armv7l.patch
       > patching file cmake/builtin-config-ix.cmake
       > Hunk #1 FAILED at 24.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/builtin-config-ix.cmake.rej
       > patching file lib/builtins/CMakeLists.txt
       > Hunk #1 succeeded at 569 with fuzz 2 (offset 95 lines).
       > Hunk #2 FAILED at 596.
       > 1 out of 2 hunks FAILED -- saving rejects to file lib/builtins/CMakeLists.txt.rej
       For full logs, run 'nix log /nix/store/vq6bg0vldgfkvz8jsxakc8icnww7vav6-compiler-rt-libc-15.0.6.drv'.
```
