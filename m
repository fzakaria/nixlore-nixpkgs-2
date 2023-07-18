From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-embedded.llvmPackages_16.stdenv.mkDerivation failure
Date: Tue, 18 Jul 2023 22:31:11 +0000
Message-ID: <235675.c1641074781@nixpkgs.nixlore.dev>
In-Reply-To: <235675@nixpkgs.nixlore.dev>
References: <235675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235675#issuecomment-1641074781
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs ? import ./. { }, }:

let
  lStdenv = pkgs.pkgsCross.aarch64-embedded.llvmPackages_16.stdenv;
  llvmStdenvWithBintools = pkgs.overrideCC lStdenv (lStdenv.cc.override {
    bintools = pkgs.pkgsCross.aarch64-embedded.buildPackages.llvmPackages_16.bintools;
  });
in
pkgs.pkgsCross.aarch64-embedded.hello.override { stdenv = llvmStdenvWithBintools; }
```

Using llvm bintools gets us  `ld.lld`.

the build still fails with a unrelated error `lib/getprogname.c:287:4: error: "getprogname module not ported to this OS"`
