From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Tue, 12 Mar 2024 18:33:14 +0000
Message-ID: <201591.c1992304242@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-1992304242
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In spite of the PR, this is still an issue for me:
> > ```
> > $ clang -fuse-ld=lld  test.c
> > ld.lld: error: unable to find library -lunwind
> > ld.lld: error: unable to find library -lunwind
> > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
> > ```
> 
> How to reproduce this?

Have the following in your configuration.nix for your system packages:
```
clang-tools
llvmPackages.clangUseLLVM
llvmPackages.bintools
```
Clang a c file. It gives and error. Clang a c file with -fuse-ld=lld and it gives the above error
