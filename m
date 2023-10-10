From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Tue, 10 Oct 2023 22:39:01 +0000
Message-ID: <256590.c1756367869@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#issuecomment-1756367869
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin-cross is at commit [a8d8c76](https://github.com/NixOS/nixpkgs/commit/a8d8c7640fa324fca6c24ebd0ea7660957a2e556)
> 
> `nix build 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.darwin.binutils-unwrapped'` from x86_64-darwin with sandbox enabled wasn't able to build. At least two derivation failed.
> 
> `nix log 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.python3' > pkgsCross.aarch64-darwin.python3.log` `nix log 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.llvm' > pkgsCross.aarch64-darwin.llvm.log`
> 
> [pkgsCross.aarch64-darwin.llvm.log](https://github.com/NixOS/nixpkgs/files/12841452/pkgsCross.aarch64-darwin.llvm.log) [pkgsCross.aarch64-darwin.python3.log](https://github.com/NixOS/nixpkgs/files/12841453/pkgsCross.aarch64-darwin.python3.log) expected behavior [python/cpython#90905](https://github.com/python/cpython/issues/90905)
> 
> `pkgsCross.aarch64-darwin.libcxx` is fixed with this PR 👍🏻 The llvm error seems to be solvable. What solved is this change https://github.com/NixOS/nixpkgs/pull/256590/files#diff-dd802e439c9a73b6ade217547e77e33986a0dcf332d0c61337aead7e6ba1f1b2L89-R89

I finally got a chance to dig into the LLVM issue. I’ve been testing on my clang 16 branch, so I had to rebuild this branch for clang 11 to test and confirm, and that took a little bit. This is the issue.

https://github.com/NixOS/nixpkgs/blob/a68655c5eb93bc593f23a16b64a63edf9d2d9d21/pkgs/development/compilers/llvm/11/llvm/default.nix#L267-L271

LLVM needs a native compiler when doing a cross build. That is set up correctly, but the native compiler also needs certain dependencies propagated to it (such as the path to `libc++abi.dylib`), which does not happen. I have a patch for that, but since cross-compiling LLVM itself is not strictly necessary, it’s out of scope for this PR.

However, I do have a patch, but I want to make sure it applies and works across all of the LLVM versions. I’ll submit the PR (probably tomorrow morning EDT) for it once those finish building (for both aarch64-darwin and x86_64-darwin cross).
