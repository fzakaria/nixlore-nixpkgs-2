From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix build with updated Darwin stdenv
Date: Mon, 12 Jun 2023 22:01:12 +0000
Message-ID: <234868.c1588164492@nixpkgs.nixlore.dev>
In-Reply-To: <234868@nixpkgs.nixlore.dev>
References: <234868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234868#issuecomment-1588164492
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rav1e was updated recently, so I’m going to test to see whether this fix is still necessary. I’m not able to reproduce using the following. The build succeeds.

Note: Using a newer LLVM is required because the older one uses the `strip` from cctools. #237429 must be applied to fix the build with cctools-llvm and a newer LLVM.

```
$ nix repl . --system x86_64-darwin
nix-repl> stdenvCctoolsLlvm = overrideCC stdenv (stdenv.cc.override {
  bintools = stdenv.cc.bintools.override {
    bintools = stdenv.cc.bintools.bintools.override {
      cctools = darwin.cctools-llvm.override { llvmPackages = llvmPackages_15; };
    };
  };
  libc = pkgs.darwin.Libsystem;
})
nix-repl> :b rav1e.override { stdenv = stdenvCctoolsLlvm; }
```
