From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to craft an environment with overridden glibc
Date: Sun, 13 Mar 2022 15:48:55 +0000
Message-ID: <129595.c1066128781@nixpkgs.nixlore.dev>
In-Reply-To: <129595@nixpkgs.nixlore.dev>
References: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-1066128781
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how to do this to generate a gcc cross-compiler?

I've tried
```
buildCC = pkgs: glibc: with pkgs;
let
  cc = wrapCCWith {
    cc = gcc-unwrapped;
    libc = glibc;
    bintools = binutils.override {
      libc = glibc;
    };
  };
in
(overrideCC stdenv cc).cc.cc;
```
which i use with `(buildCC pkgsCross.my-target-system)`

but it seems to generate a gcc compiled for the target arch, instead of a cross-compiler
