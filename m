From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Sun, 08 Oct 2023 18:48:59 +0000
Message-ID: <256590.c1752128898@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#issuecomment-1752128898
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin-cross is at commit a8d8c7640fa324fca6c24ebd0ea7660957a2e556

`nix build 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.darwin.binutils-unwrapped'` from x86_64-darwin with sandbox enabled wasn't able to build. At least two derivation failed.

`nix log 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.python3' > pkgsCross.aarch64-darwin.python3.log`
`nix log 'git+file:.?ref=darwin-cross#pkgsCross.aarch64-darwin.llvm' > pkgsCross.aarch64-darwin.llvm.log`

[pkgsCross.aarch64-darwin.llvm.log](https://github.com/NixOS/nixpkgs/files/12841452/pkgsCross.aarch64-darwin.llvm.log)
[pkgsCross.aarch64-darwin.python3.log](https://github.com/NixOS/nixpkgs/files/12841453/pkgsCross.aarch64-darwin.python3.log) expected behavior https://github.com/python/cpython/issues/90905


`pkgsCross.aarch64-darwin.libcxx` is fixed with this PR 👍🏻 The llvm error seems to be solvable.
What solved is this change https://github.com/NixOS/nixpkgs/pull/256590/files#diff-dd802e439c9a73b6ade217547e77e33986a0dcf332d0c61337aead7e6ba1f1b2L89-R89
