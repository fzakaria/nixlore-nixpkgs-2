From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 20:10:55 +0000
Message-ID: <194634.rc999890699@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999790443@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999790443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999890699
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

@misuzu thanks for looking into this; I'll commit your suggestion and add a note saying that we can drop this change in future `llvmPackages`

---

committed in: https://github.com/NixOS/nixpkgs/pull/194634/commits/3160ebc908d51ddea05a10698ba8ac6697789e4b
