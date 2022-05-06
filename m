From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Fri, 06 May 2022 10:59:20 +0000
Message-ID: <148048.c1119495845@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-1119495845
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can fix that error by passing appropriate `-dirafter` to infer using `--Xclang`:
```
infer run --Xclang "-idirafter /nix/store/bd9k3zwm0b3p8k3qw0nlk71vzfa5hn8n-glibc-2.34-115-dev/include -isystem /nix/store/93nqf7a87lcavvfy6qanfxv00wbizxr2-compiler-rt-libc-11.1.0-dev/include -isystem /nix/store/93nqf7a87lcavvfy6qanfxv00wbizxr2-compiler-rt-libc-11.1.0-dev/include" -- clang lhd.c
```
One can use `clang -### -c lhd.c` to find the relevant options.

But then the next error is a failed `ld` invocation, not able to find `crt1.o` and others and I don't see how to fix that.
(Which is similar to the linker error that you got compiling from source...)
