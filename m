From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compilers/ghc: reflect musl/glibc correctly in meta.platforms
Date: Sun, 22 Jan 2023 23:28:32 +0000
Message-ID: <212188.c1399640328@nixpkgs.nixlore.dev>
In-Reply-To: <212188@nixpkgs.nixlore.dev>
References: <212188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212188#issuecomment-1399640328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
$ nix eval --impure --expr 'with (import ./. {}); haskell.compiler.ghc924Binary.meta.platforms'
[ "aarch64-darwin" "aarch64-linux" "i686-linux" "x86_64-darwin" "x86_64-linux" ]
```

After:

```
$ nix eval --impure --expr 'with (import ./. {}); lib.concatMap lib.systems.doublesFromPattern haskell.compiler.ghc924Binary.meta.platforms'
[ "aarch64-darwin" "aarch64-linux" "i686-linux" "x86_64-darwin" "x86_64-linux" ]
```
