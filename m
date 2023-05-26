From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Fri, 26 May 2023 21:33:44 +0000
Message-ID: <229786.c1564983121@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#issuecomment-1564983121
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the outpaths.nix check locally, this is what I see right before the eval fails:

```
[...snip...]
instantiated 'llvm-manpages-15.0.7' -> '/nix/store/2msilg6yh3p7493r1xv7mdb0j432s4mz-llvm-manpages-15.0.7.drv'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'llvmPackages'
evaluating attribute '__unfix__'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'bintools'
evaluating file '/home/vin/workspace/vcs/nixpkgs/master/pkgs/development/compilers/llvm/11/bintools/default.nix'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'bintools-unwrapped'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'bintoolsNoLibc'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'clang'
evaluating attribute 'aarch64-darwin'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'clang-manpages'
evaluating attribute 'aarch64-darwin'
evaluating attribute 'recurseForDerivations'
evaluating attribute 'clang-polly-unwrapped'
evaluating attribute 'aarch64-darwin'
error:
[...snip...]
```


Note that this is specifically a problem on the aarch64-darwin eval -- all other platforms are fine. You can reproduce this by looking at https://github.com/NixOS/ofborg#running-meta-checks-locally and commenting out all the architectures except for aarch64-darwin. (I ran with `-vvv` to get the above output.)

Dunno what's going on there, but maybe this will help you diagnose.
