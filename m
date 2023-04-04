From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Tue, 04 Apr 2023 13:38:58 +0000
Message-ID: <223282.rc1157272853@nixpkgs.nixlore.dev>
In-Reply-To: <223282.patch.2c627d9c7022@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.patch.2c627d9c7022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1157272853
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
> @@ -0,0 +1,433 @@
> [...]
> +    rm test/tools/llvm-dwarfdump/X86/prettyprint_types.s
> +    rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s
> +
> +    # !!! Note: these tests are removed in LLVM 16.
> +    #
> +    # See here for context: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999790443
> +    rm test/CodeGen/RISCV/rv32zbp.ll
> +    rm test/CodeGen/RISCV/rv64zbp.ll

These tests aren't there anymore:
```
llvm> unpacking sources
llvm> unpacking source archive /nix/store/hz4lqmilnyr5kpbawcrrxgi3xb85rl7g-llvm-src-16.0.0
llvm> source root is llvm-src-16.0.0/llvm
llvm> unpackPhase completed in 34 seconds
llvm> patching sources
llvm> applying patch /nix/store/sinjjzbn52f5665m1i2mvj239kp3anpk-gnu-install-dirs.patch
llvm> patching file CMakeLists.txt
llvm> Hunk #1 succeeded at 995 (offset 53 lines).
llvm> patching file cmake/modules/AddLLVM.cmake
llvm> Hunk #1 succeeded at 874 (offset 30 lines).
llvm> Hunk #2 succeeded at 2043 (offset 36 lines).
llvm> Hunk #3 succeeded at 2312 (offset 41 lines).
llvm> patching file cmake/modules/AddOCaml.cmake
llvm> patching file cmake/modules/CMakeLists.txt
llvm> Hunk #1 succeeded at 127 (offset -1 lines).
llvm> patching file docs/CMake.rst
llvm> patching file tools/llvm-config/BuildVariables.inc.in
llvm> patching file tools/llvm-config/llvm-config.cpp
llvm> Hunk #1 succeeded at 366 (offset -3 lines).
llvm> applying patch /nix/store/syssfm9j83s7hlyhxgsn7bn2lbkh5rdz-llvm-lit-cfg-add-libs-to-dylib-path.patch
llvm> patching file test/Unit/lit.cfg.py
llvm> Hunk #2 succeeded at 58 (offset 2 lines).
llvm> patching file test/lit.cfg.py
llvm> Hunk #2 succeeded at 348 (offset 10 lines).
llvm> applying patch /nix/store/lzwpi2h5bwgjl91d7csfcm5vvrz88bf9-lit-shell-script-runner-set-dyld-library-path.patch
llvm> patching file utils/lit/lit/TestRunner.py
llvm> applying patch /nix/store/rcdzyb4rkml4hhjdg3xbscipaz94v3jk-gnu-install-dirs-polly.patch
llvm> patching file tools/polly/cmake/polly_macros.cmake
llvm> applying patch /nix/store/gr73nf6sca9nyzl88x58y3qxrav04yhd-polly-lit-cfg-add-libs-to-dylib-path.patch
llvm> patching file tools/polly/test/lit.cfg
llvm> rm: cannot remove 'test/CodeGen/RISCV/rv32zbp.ll': No such file or directory
llvm> /nix/store/515hrcrbv9iykk5kxpqfhfq0h2803nnj-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/8d69qr14szhmxr8jmdymmw320qxan8aw-llvm-16.0.0.drv' failed with exit code 1;
```
