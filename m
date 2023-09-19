From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Account for NIX_LDFLAGS and NIX_CFLAGS_LINK in linkType
Date: Tue, 19 Sep 2023 08:40:01 +0000
Message-ID: <253116.r1632727100@nixpkgs.nixlore.dev>
In-Reply-To: <253116@nixpkgs.nixlore.dev>
References: <253116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253116#pullrequestreview-1632727100
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`pkgsStatic.pkgsLLVM.bash` built and launched

There were errors like this, but they were there before too so not a regression.
```
bash> x86_64-unknown-linux-musl-ld: error: undefined symbol: termsig_handler
bash> >>> referenced by head.c:146
bash> >>>               head.o:(head_builtin)
bash> >>> referenced by head.c:82
bash> >>>               head.o:(file_head)
bash> >>> referenced by head.c:88
bash> >>>               head.o:(file_head)
bash> x86_64-unknown-linux-musl-ld: error: undefined symbol: interrupt_state
bash> >>> referenced by head.c:146
bash> >>>               head.o:(head_builtin)
bash> >>> referenced by head.c:0
bash> >>>               head.o:(file_head)
bash> x86_64-unknown-linux-musl-ld: error: undefined symbol: throw_to_top_level
bash> >>> referenced by head.c:146
bash> >>>               head.o:(head_builtin)
bash> >>> referenced by head.c:82
bash> >>>               head.o:(file_head)
bash> >>> referenced by head.c:88
bash> >>>               head.o:(file_head)
bash> x86_64-unknown-linux-musl-ld: error: undefined symbol: builtin_help
bash> >>> referenced by head.c:122
bash> >>>               head.o:(head_builtin)
bash> x86_64-unknown-linux-musl-ld: error: undefined symbol: builtin_usage
bash> >>> referenced by head.c:124
bash> >>>               head.o:(head_builtin)
bash> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
bash> make[1]: *** [Makefile:169: tty] Error 1
bash> clang-11: make[1]: *** [Makefile:175: tee] Error 1
bash> error: linker command failed with exit code 1 (use -v to see invocation)
```

Probably something to do with the shared flag

`bash> x86_64-unknown-linux-musl-clang -shared -Wl,-soname,head   -o head head.o`

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
