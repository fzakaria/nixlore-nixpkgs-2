From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some `libc++abi` symbols are missing with LLVM12+'s `stdenv` on Darwin
Date: Sat, 20 Jan 2024 12:25:41 +0000
Message-ID: <166205.c1902081741@nixpkgs.nixlore.dev>
In-Reply-To: <166205@nixpkgs.nixlore.dev>
References: <166205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166205#issuecomment-1902081741
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/c79898ec62912f8ffe7ecf5edc610342649d2a8d/pkgs/servers/sql/postgresql/ext/postgis.nix#L38-L40
> 
> Hey it looks like we wound up with 33 copy-and-pastes of this code:
> 
> ```
> $ rg 'https://github.com/NixOS/nixpkgs/issues/166205' | wc -l
> 33
> ```
> 
> This means that when there's a bug in the copy-and-pasted code (which there is -- it breaks CI if `stdenv.cc.libcxx` exists but lacks a `cxxabi` subattribute) we need 33 separate fixes.
> 
> One of Nix's superpowers is that it provides abstraction, so we can refactor instead of copying and pasting. Please use those superpowers next time -- probably by changing `ld-wrapper` to add `-l${stdenv.cc.libcxx.cxxabi.libName}` automatically. That way, if there's a bug it can be fixed in one place instead of having to make thirty-three different changes, like these:
> 
>     * [34c3989](https://github.com/NixOS/nixpkgs/commit/34c3989a0e8ce395a6b28397848ee07eade3509e)
> 
>     * [895dbe8](https://github.com/NixOS/nixpkgs/commit/895dbe8aa68b373c2c033a4c627d4f5b13da7e24)
> 
>     * [9d96656](https://github.com/NixOS/nixpkgs/commit/9d966564329d31c23301d2517dc999858a704b04)
> 
>     * [caab415](https://github.com/NixOS/nixpkgs/commit/caab4159953f2bb254602cca50fc89f28703fed1)
> 
>     * [1bb69e8](https://github.com/NixOS/nixpkgs/commit/1bb69e8dfd520cf5b513699b5043dccc35ed09f4)
> 
>     * [8670f50](https://github.com/NixOS/nixpkgs/commit/8670f502d0d19b68c617dd42539df1b9605e2486)
> 
>     * [ad34020](https://github.com/NixOS/nixpkgs/commit/ad340203577eb36090b1afce7ec9c4fc15dff41d)
> 
>     * [eca13b3](https://github.com/NixOS/nixpkgs/commit/eca13b37fd12f76a9f261427415fbc222423f4f5)
> 
>     * [0917ca9](https://github.com/NixOS/nixpkgs/commit/0917ca9988103ef0abef67c1715360b1c368d4dd)
> 
>     * [587ee6e](https://github.com/NixOS/nixpkgs/commit/587ee6e31b0a0c14d8da07d516f0bb9cfe792ddf)
> 
>     * ... and on, and on ...

@amjoseph-nixpkgs  thats a very good find ! we should fix it, is it darwin specific ?
