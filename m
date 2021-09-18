From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 10:51:04 +0000
Message-ID: <130441.c922258159@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922258159
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dunno. It fails very early, when linking with cabal, with
```
Linking utils/ghc-cabal/dist/build/tmp/ghc-cabal ...
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
utils/genprimopcode/ghc.mk:19: utils/genprimopcode/dist/package-data.mk: No such file or directory
```
so maybe it’s just a small bug in the build scripts that crept it, given that it used to work just fine (certainly with `e12d6af863bfb6aa2d68321fd8cd6c08f8f240e6`  which is on `release-20.09`, with https://github.com/NixOS/nixpkgs/commit/35192bf8c4151c57aa6d37064ffeeee5510ce397, applied, and GHC -8.8.4)? I guess I could try to bisect it…

Yuck, bisecting requires building lots and lots of stuff, including GCC. I don’t think I want to burden my laptop with that right now :-/
