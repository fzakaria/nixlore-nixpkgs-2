From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some `libc++abi` symbols are missing with LLVM12+'s `stdenv` on Darwin
Date: Sat, 20 Jan 2024 06:26:40 +0000
Message-ID: <166205.c1901781778@nixpkgs.nixlore.dev>
In-Reply-To: <166205@nixpkgs.nixlore.dev>
References: <166205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166205#issuecomment-1901781778
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c79898ec62912f8ffe7ecf5edc610342649d2a8d/pkgs/servers/sql/postgresql/ext/postgis.nix#L38-L40

Hey it looks like we wound up with 33 copy-and-pastes of this code:

```
$ rg 'https://github.com/NixOS/nixpkgs/issues/166205' | wc -l
33
```

This means that when there's a bug in the copy-and-pasted code (which there is -- it breaks CI if `stdenv.cc.libcxx` exists but lacks a `cxxabi` subattribute) we need 33 separate fixes.

One of Nix's superpowers is that it provides abstraction, so we can refactor instead of copying and pasting.  Please use those superpowers next time -- probably by changing `ld-wrapper` to add `-l${stdenv.cc.libcxx.cxxabi.libName}` automatically.  That way, if there's a bug it can be fixed in one place instead of having to make thirty-three different changes, like these:

- https://github.com/NixOS/nixpkgs/pull/282221/commits/34c3989a0e8ce395a6b28397848ee07eade3509e
- https://github.com/NixOS/nixpkgs/pull/282221/commits/895dbe8aa68b373c2c033a4c627d4f5b13da7e24
- https://github.com/NixOS/nixpkgs/pull/282221/commits/9d966564329d31c23301d2517dc999858a704b04
- https://github.com/NixOS/nixpkgs/pull/282221/commits/caab4159953f2bb254602cca50fc89f28703fed1
- https://github.com/NixOS/nixpkgs/pull/282221/commits/1bb69e8dfd520cf5b513699b5043dccc35ed09f4
- https://github.com/NixOS/nixpkgs/pull/282221/commits/8670f502d0d19b68c617dd42539df1b9605e2486
- https://github.com/NixOS/nixpkgs/pull/282221/commits/ad340203577eb36090b1afce7ec9c4fc15dff41d
- https://github.com/NixOS/nixpkgs/pull/282221/commits/eca13b37fd12f76a9f261427415fbc222423f4f5
- https://github.com/NixOS/nixpkgs/pull/282221/commits/0917ca9988103ef0abef67c1715360b1c368d4dd
- https://github.com/NixOS/nixpkgs/pull/282221/commits/587ee6e31b0a0c14d8da07d516f0bb9cfe792ddf
- ... and on, and on ...
