From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Wed, 10 May 2023 17:11:50 +0000
Message-ID: <230870.c1542545455@nixpkgs.nixlore.dev>
In-Reply-To: <230870@nixpkgs.nixlore.dev>
References: <230870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230870#issuecomment-1542545455
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m working on a bump of the Darwin stdenv to LLVM 15 in #229786. As part of that, I’m refactoring the build process and cleaning things up a bit. I made setting `NIX_COREFOUNDATION_RPATH` conditional based on the target platform. I am able to successfully `nix build .#pkgsCross.gnu64.hello` and run it on a Linux NixOS machine. Does that cover your use case?
> 

Great work, thank you!

My particular use-case is to build bit-for-bit reproducible disk images for raspberry pi. `NIX_COREFOUNDATION_RPATH` lengthens binary rpaths so that not even `pathelf` can salvage reproducibility.

I wrote a test for a similar problem with `lib64` directories that can be used to verify whether this issue is fixed:

```sh
$ export MY_NIXPKGS_DIR=...
# before this PR
$ nix build --rebuild --override-input nixpkgs "$MY_NIXPKGS_DIR" -L github:eliasnaur/nix-lib64-rpath 2>&1 |rg NIX_COREFOUNDATION_RPATH
demonstrate-lib64-rpath-armv6l-unknown-linux-musleabihf> NIX_COREFOUNDATION_RPATH: /nix/store/6g3l83hj6j4snkk3y3m2i9yv1i93p914-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
# after this PR
$ nix build --rebuild --override-input nixpkgs "$MY_NIXPKGS_DIR" -L github:eliasnaur/nix-lib64-rpath 2>&1 |rg NIX_COREFOUNDATION_RPATH
demonstrate-lib64-rpath-armv6l-unknown-linux-musleabihf> NIX_COREFOUNDATION_RPATH: 
```

Let me know, and I'll close this PR.

> Note that I’m not trying to step on the toes of any other PRs, but if the stdenv update results in other issues being resolved, I’d like to identify and address those.

This PR is not even mine, and I don't understand the stdenv machinery well. I'm just trying to obtain reproducibility, and if you're doing the hard work, then great!
