From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.llvmPackages.libcxxStdenv does not produce static c++ binaries
Date: Sat, 04 Nov 2023 23:04:53 +0000
Message-ID: <111010.c1793575854@nixpkgs.nixlore.dev>
In-Reply-To: <111010@nixpkgs.nixlore.dev>
References: <111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111010#issuecomment-1793575854
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an additional problem. -lc++abi is appearing on the link line before -lc++ which is the root cause of the original messages in this thread. Additionally, -lc needs to appear after both of these. With those changes, I get a binary I can run.
`nix-support/libcxx-ldflags` contains: `-stdlib=libc++ -lc++abi`. These are the flags clang++ is passing to the linker:

```
"-lc++abi"
"-lc++"
"-lm"
"--start-group"
"-lgcc"
"-lgcc_eh"
"-lc"
"--end-group"
```

So as a workaround, I can get a functioning binary by compiling the original example with `$CXX $src -o hello -static -lc++`.
