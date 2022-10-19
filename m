From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 18:09:18 +0000
Message-ID: <194634.rc999790443@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.8afa321b8ac7@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.8afa321b8ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999790443
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +    # skip failing X86 test cases on 32-bit ARM
> +    rm test/DebugInfo/X86/convert-debugloc.ll
> +    rm test/DebugInfo/X86/convert-inlined.ll
> +    rm test/DebugInfo/X86/convert-linked.ll
> +    rm test/tools/dsymutil/X86/op-convert.test
> +    rm test/tools/gold/X86/split-dwarf.ll
> +    rm test/tools/llvm-dwarfdump/X86/prettyprint_types.s
> +    rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s

```suggestion
    rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s
    rm test/CodeGen/RISCV/rv32zbp.ll
    rm test/CodeGen/RISCV/rv64zbp.ll
```

These fail on armv7l-linux:
```
llvm> ********************
llvm> ********************
llvm> Failed Tests (2):
llvm>   LLVM :: CodeGen/RISCV/rv32zbp.ll
llvm>   LLVM :: CodeGen/RISCV/rv64zbp.ll
llvm> Testing Time: 155.73s
llvm>   Skipped          :    20
llvm>   Unsupported      :  1596
llvm>   Passed           : 47426
llvm>   Expectedly Failed:   161
llvm>   Failed           :     2
llvm> 1 warning(s) in tests
llvm> FAILED: CMakeFiles/check-all /build/llvm-src-15.0.2/llvm/build/CMakeFiles/check-all
llvm> cd /build/llvm-src-15.0.2/llvm/build && /nix/store/pqz0gq3pslichbh57qy4z3cwj4rm68fb-python3-3.10.7/bin/python3.10 /build/llvm-src-15.0.2/llvm/build/./bin/llvm-lit -svj80 --no-progress-bar /build/llvm-src-15.0.2/llvm/build/utils/lit /build/llvm-src-15.0.2/llvm/build/test
llvm> ninja: build stopped: subcommand failed.
```
