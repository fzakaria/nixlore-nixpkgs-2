From: "dinkopehar" <dinkopehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crystal:_1.2.2_=E2=86=92_1.3.2?=
Date: Wed, 26 Jan 2022 17:59:18 +0000
Message-ID: <156882.c1022449796@nixpkgs.nixlore.dev>
In-Reply-To: <156882@nixpkgs.nixlore.dev>
References: <156882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156882#issuecomment-1022449796
X-GitHub-Login: dinkopehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @dinko-pehar, I normally use something like:
> 
> ```
> env NIX_PATH="nixpkgs=$PWD" nix-shell -p crystal_1_3
> ```
> 
> for testing, hope it helps. (On the root of the repo with the changes checked out)
> 
> Thanks for the merge request. :3

Yeah, I use that also, here is the whole output:

```
this derivation will be built:
  /nix/store/ygic0pprgx7rnqg1qs7zs3psm74h3jwq-crystal-1.3.2.drv
building '/nix/store/ygic0pprgx7rnqg1qs7zs3psm74h3jwq-crystal-1.3.2.drv'...
unpacking sources
unpacking source archive /nix/store/wm1djxwf48pnfjg5l6w94fk83skjfj3w-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash CRYSTAL_CONFIG_VERSION=1.3.2 all docs
/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash: src/llvm/ext/find-llvm-config: /bin/sh: bad interpreter: No such file or directory
Makefile:196: *** "Could not locate compatible llvm-config, make sure it is installed and in your PATH, or set LLVM_CONFIG. Compatible versions: 13.0 12.0 11.1 11.0 10.0 9.0 8.0 7.1 6.0 5.0 4.0 3.9 3.8.  Stop.
error: builder for '/nix/store/ygic0pprgx7rnqg1qs7zs3psm74h3jwq-crystal-1.3.2.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/wm1djxwf48pnfjg5l6w94fk83skjfj3w-source
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: -j8 -l8 SHELL=/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash CRYSTAL_CONFIG_VERSION=1.3.2 all docs
       > /nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash: src/llvm/ext/find-llvm-config: /bin/sh: bad interpreter: No such file or directory
       > Makefile:196: *** "Could not locate compatible llvm-config, make sure it is installed and in your PATH, or set LLVM_CONFIG. Compatible versions: 13.0 12.0 11.1 11.0 10.0 9.0 8.0 7.1 6.0 5.0 4.0 3.9 3.8.  Stop.
       For full logs, run 'nix log /nix/store/ygic0pprgx7rnqg1qs7zs3psm74h3jwq-crystal-1.3.2.drv'.
```

I don't see it when I do `nix-build -A crystal_1_2` . I've added `crystal_1_3` to all_packages ?
