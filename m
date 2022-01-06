From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsLLVM.llvmPackages.stdenv does not work: fatal error: 'cstdio' file not found
Date: Thu, 06 Jan 2022 22:25:20 +0000
Message-ID: <153759.c1006980120@nixpkgs.nixlore.dev>
In-Reply-To: <153759@nixpkgs.nixlore.dev>
References: <153759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153759#issuecomment-1006980120
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to boil down to an issue in the `llvmPackages` bootstrapping logic, namely `llvmPackages.clang` picking the wrong wrapper for clang in this line:

https://github.com/NixOS/nixpkgs/blob/952aa6f820ce6ec717425c54b5817c81aac279c5/pkgs/development/compilers/llvm/7/default.nix#L99

The choice is made based on `stdenv.cc`, so for `pkgsLLVM.llvmPackages.cc`, we are looking at `pkgsLLVM.buildPackages.stdenv.cc` which is the C compiler used to build the package set used to build `pkgsLLVM` which turns out to be `gcc`.

The fix probably involves looking at `targetPackages.stdenv.cc` or similar to get a sense of what the default compiler of the *current* package set is supposed to be.

Another quite bizarre issue I *can't yet* explain is that `pkgsLLVM.llvmPackages.stdenv.cc.bintools` turns out to be GNU binutils when it clearly shouldn't.
