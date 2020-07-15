From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Wed, 15 Jul 2020 19:14:31 +0000
Message-ID: <91930.c658954476@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-658954476
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbvermaa I tried to use that `-full.tar.gz` tarball in order to write a derivation from scratch. Here's my attempt:

https://github.com/doronbehar/nixpkgs/blob/julia-latest/pkgs/development/compilers/julia/default.nix

It fails with:

```
Could not find working curl, wget, or fetch.
You need to install one of these to download dependencies.
make[1]: *** [/build/julia-1.4.2/deps/suitesparse.mk:144: /build/julia-1.4.2/deps/srccache/SuiteSparse.v5.4.0-2.x86_64-linux-gnu.tar.gz] Error 1
make: *** [Makefile:60: julia-deps] Error 2
```

Naturally I didn't further attempt to add curl or wget to the inputs, as that would fail in a sandbox as well. I've opened an issue upstream: https://github.com/JuliaLang/julia/issues/36604 complaining that that `-full.tar.gz` tarball doesn't really contain all dependencies.
