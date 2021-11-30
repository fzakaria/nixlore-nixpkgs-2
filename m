From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Tue, 30 Nov 2021 07:42:58 +0000
Message-ID: <142901.c982365488@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-982365488
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda dislike #122778 and want to make `llvmPackages.stdenv` use LLVM `bintools` by default.
Using `ld.bfd` in LLVM stdenv is so surprising and troublesome since we'd expect LLVM `stdenv` uses LLVM toolchains. And currently in `chromium` and `firefox` we actually need to explicitly introduce back `ld.lld`. I don't think there such a "linker of platform". Linkers are independent from platform. They are details of building process.
