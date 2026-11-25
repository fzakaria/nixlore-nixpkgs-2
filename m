From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/ld-wrapper: Don't attempt to escape special characters
Date: Wed, 25 Nov 2026 21:32:44 +0000
Message-ID: <226166.r6065268422@nixpkgs.nixlore.dev>
In-Reply-To: <226166@nixpkgs.nixlore.dev>
References: <226166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226166#pullrequestreview-6065268422
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn’t work. Response files are parsed by a shell-like tokenizer: LLVM’s [`TokenizeGNUCommandLine`](https://github.com/llvm/llvm-project/blob/llvmorg-21.1.8/llvm/lib/Support/CommandLine.cpp#L822-L881) (which the [clang driver uses](https://github.com/llvm/llvm-project/blob/llvmorg-21.1.8/clang/lib/Driver/Driver.cpp#L7192-L7207)) and libiberty’s [`buildargv`](https://github.com/gcc-mirror/gcc/blob/releases/gcc-16.2.0/libiberty/argv.c#L167-L283) (see also [GCC’s `@file` docs](https://gcc.gnu.org/onlinedocs/gcc/Overall-Options.html)). So `echo` joining arguments with spaces breaks any argument containing whitespace, quotes or backslashes. With this change,

- `-DSP="a b"` turns into `-DSP=a` plus an input file `b`;
- `-DQ="s"` loses its quotes;
- `-DBS=a\b` loses its backslash;
- `it's` swallows the next argument;
- tabs and newlines, the case from #226034, are still broken;
- `echo` also eats a leading `-n`/`-e`/`-E`.

`%q` is already nearly correct; it only fails on control characters because it outputs bash’s `$'…'` syntax.

To fix this, we need to encode for the tokenizers in question ourselves. The two tokenizers disagree about backslashes inside single quotes ([LLVM](https://github.com/llvm/llvm-project/blob/llvmorg-21.1.8/llvm/lib/Support/CommandLine.cpp#L852-L853) treats them as escapes, [libiberty](https://github.com/gcc-mirror/gcc/blob/releases/gcc-16.2.0/libiberty/argv.c#L223-L226) as literal), so backslashes have to go outside the quotes. This encoding works simultaneously with all of clang, gcc, nixpkgs’s [`expand-response-params`](https://github.com/NixOS/nixpkgs/blob/571c71e6f73af34a229414f51585738894211408/pkgs/by-name/ex/expand-response-params/expand-response-params.c), and POSIX shell:

```bash
args=("${args[@]//\'/\'\"\'\"\'}")   # '  →  '"'"'
args=("${args[@]//\\/\'\\\\\'}")     # \  →  '\\'
printf "'%s'\n" "${args[@]}" > "$responseFile"
```
