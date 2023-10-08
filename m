From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sun, 08 Oct 2023 20:44:18 +0000
Message-ID: <258614.c1752157489@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1752157489
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested a few cross scenarios and they work well, I didn't find any breakage so far. The compilers and runtimes build, and they produce a `hello` binary which works under qemu.

Tested:

* x86_64-linux host -> aarch64-linux
* aarch64-linux host -> x86_64-linux

With config tuple ending -gnu, and [-musl (static on/off, useLLVM on/off)].

More details of what I did and how can be expanded below including nix build invocations.

Details of what I tested
`nixpkgs/(staging@2c70ec4a27b5 + PR258614)`: I was able to cross-build and run `hello` from x86_64-linux to aarch64-unknown-linux-musl with `useLLVM = true` and `isStatic = true` (also `isStatic = false`) via:
```
time NIX_PATH=nixpkgs=. nix build --impure --expr '(import <nixpkgs> {
  overlays = [(self: super: {llvmPackages = self.llvmPackages_17;})];
  crossSystem = { config = "aarch64-unknown-linux-musl"; useLLVM = true; isStatic = true; };
}).hello'
```
Additionally, cross-build x86_64-linux -> aarch64-linux, using gnu but clang 17 as the compiler:
```
time NIX_PATH=nixpkgs=. nix build --impure --expr '(import <nixpkgs> {
  crossSystem = { config = "aarch64-unknown-linux-gnu"; }; 
  overlays = [(self: super: {
    llvmPackages = self.llvmPackages_17;
    hello = super.hello.override { stdenv = self.overrideCC self.stdenv self.buildPackages.clang; };
  })]; }).hello'
```
I've done the same thing as above on a aarch64-linux host, `staging-next@f0e1ff90d50dc25` + This PR; testing setting `crossSystem.config` = `x86_64-unknown-linux-musl` and `x86_64-unknown-linux-gnu`.
