From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 20:09:26 +0000
Message-ID: <194634.rc999889634@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999790443@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999790443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999889634
X-GitHub-Login: rrbutani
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

If I'm understanding correctly filecheck is complaining about seeing:
```risc-v
  rev8 a0, a0
  rori a0, a0, 32
  ret
```

instead of:
```risc-v
  rev8.w a0, a0
  ret
```
when ZBP is enabled?
(and something similarly mismatched for `bswap_rotl_i64`)

It's kind of curious that we don't seem to error on this on aarch64/x86_64 but, given that it looks like those tests (along with support for that extension in general) [have been dropped in LLVM 16](https://github.com/llvm/llvm-project/commit/182aa0cbe0cd86dbf91e9d0e647eec736461f0b7#diff-111093152696dbf9fa35b4948b543cdd57b42b149aead45d7864f80f9c0cafa3) it's probably not worth looking into further.
