From: "arjunkathuria" <arjunkathuria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Fri, 09 Jun 2023 12:26:22 +0000
Message-ID: <149692.c1584493379@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1584493379
X-GitHub-Login: arjunkathuria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening with `doctest` too. using GHC-8.10.7 on `aarch64-darwin` non-rosetta, trying to run a profiling build.
This particular ghc would be using the llvm-backend on ARM chips running natively iirc, would that be involved in this ?
```
 > Linking dist/build/doctest/doctest ...
 > /nix/store/b0d5xkncz7jn72kkgzsaizpk9170mybf-clang-wrapper-11.1.0/bin/ld: line 269: 47083 Segmentation fault: 11  /nix/store/504j6b0jja97y5w2jfzwpgc4m35b6mm1-cctools-binutils-darwin-973.0.1/bin/ld @<(printf "%q\n" ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"})
 > clang-11: error: linker command failed with exit code 139 (use -v to see invocation)
 > `cc' failed in phase `Linker'. (Exit code: 139)
```
cc: @sternenseemann
