From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Fri, 12 Aug 2022 11:27:57 +0000
Message-ID: <126829.c1213012514@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-1213012514
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @Ericson2314, `pkgsCross.aarch64-darwin` remains broken and would be nice to have, in case the route to solution is obvious to you.

```
$ nix build --dry-run nixpkgs#pkgsCross.aarch64-darwin.stdenv.cc
error: infinite recursion encountered

       at /nix/store/d5c6h5p16jg2rna7db5y4s3y19dmwvx6-source/pkgs/top-level/all-packages.nix:12102:16:

        12101|   bash = lowPrio (callPackage ../shells/bash/5.1.nix {
        12102|     binutils = stdenv.cc.bintools;
             |                ^
        12103|   });
(use '--show-trace' to show detailed location information)
```
