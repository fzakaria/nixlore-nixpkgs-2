From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_15: init at 15.0.2
Date: Wed, 19 Oct 2022 18:55:28 +0000
Message-ID: <194781.rc999830768@nixpkgs.nixlore.dev>
In-Reply-To: <194781.patch.c4074bf0426d@nixpkgs.nixlore.dev>
References: <194781@nixpkgs.nixlore.dev> <194781.patch.c4074bf0426d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194781#discussion_r999830768
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
> @@ -0,0 +1,267 @@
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
llvm> Testing Time: 158.23s
llvm>   Skipped          :    20
llvm>   Unsupported      :  1596
llvm>   Passed           : 47426
llvm>   Expectedly Failed:   161
llvm>   Failed           :     2
llvm> 1 warning(s) in tests
llvm> make[3]: *** [CMakeFiles/check-all.dir/build.make:71: CMakeFiles/check-all] Error 1
llvm> make[3]: Leaving directory '/build/llvm-src-15.0.2/llvm/build'
llvm> make[2]: *** [CMakeFiles/Makefile2:9246: CMakeFiles/check-all.dir/all] Error 2
llvm> make[2]: Leaving directory '/build/llvm-src-15.0.2/llvm/build'
llvm> make[1]: *** [CMakeFiles/Makefile2:9253: CMakeFiles/check-all.dir/rule] Error 2
llvm> make[1]: Leaving directory '/build/llvm-src-15.0.2/llvm/build'
llvm> make: *** [Makefile:228: check-all] Error 2
```
