From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Fri, 21 May 2021 14:58:39 +0000
Message-ID: <122586.c846012812@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846012812
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -A pkgsStatic.haskellPackages.random`

Ah, thanks, I didn't realize it was this easy.

I tried this on the current `haskell-updates` branch (at commit 00cca094c4d):

```console
$ nix-build -A pkgsStatic.haskellPackages.random
...
Preprocessing library for splitmix-0.1.0.3..
Building library for splitmix-0.1.0.3..
[1 of 4] Compiling Data.Bits.Compat ( src-compat/Data/Bits/Compat.hs, dist/build/Data/Bits/Compat.o )
[2 of 4] Compiling System.Random.SplitMix.Init ( src/System/Random/SplitMix/Init.hs, dist/build/System/Random/SplitMix/Init.o )
/nix/store/xwdw8df7hv4xgkvzjjkk1d26pg8fp8zd-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
`x86_64-unknown-linux-musl-ld' failed in phase `Merge objects'. (Exit code: 1)
builder for '/nix/store/38p7f7wcij9mkkcxm46wqgixw2smii4q-splitmix-0.1.0.3-x86_64-unknown-linux-musl.drv' failed with exit code 1
cannot build derivation '/nix/store/pckzibrv6lxbgvz37ryi99vvjxyi4dqm-random-1.2.0-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pckzibrv6lxbgvz37ryi99vvjxyi4dqm-random-1.2.0-x86_64-unknown-linux-musl.drv' failed
```

I appeared to get the same error you were seeing.

I then applied the patch from this PR, and re-ran the above Nix command:

```console
$ nix-build -A pkgsStatic.haskellPackages.random
...
/nix/store/fvdzhyccg3ikgvb8r82lxch9xbvgb7lf-random-1.2.0-x86_64-unknown-linux-musl
```

Looks like this worked, and it is linked statically!

```console
$ ls /nix/store/fvdzhyccg3ikgvb8r82lxch9xbvgb7lf-random-1.2.0-x86_64-unknown-linux-musl/lib/ghc-8.10.4/x86_64-linux-ghc-8.10.4/random-1.2.0-6zIdUIrmHInBiqbyqpDYsu/*.a
libHSrandom-1.2.0-6zIdUIrmHInBiqbyqpDYsu.a
libHSrandom-1.2.0-6zIdUIrmHInBiqbyqpDYsu_p.a
```
