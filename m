From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 24 Jul 2021 05:20:49 +0000
Message-ID: <130441.c886002195@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-886002195
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann

> > So it looks like the GHCs used for building pkgsStatics.haskell.packages.*.hello and pkgsMusl.haskellPackages.hello are both musl-linked GHCs.
>
> Not for pkgsStatic:

Ah, I didn't expect `pkgsStatic.buildPackages.ghc` to be different from `pkgsStatic.buildPackages.haskell.compiler.ghc8104` (since they are the same for the normal top-level attributes).  Although you're absolutely right:

```nix
nix-repl> ghc
«derivation /nix/store/qgp4692xsf4gjpm0ihjzq1wi0yydfh8l-ghc-8.10.4.drv»
nix-repl> haskell.compiler.ghc8104                          
«derivation /nix/store/qgp4692xsf4gjpm0ihjzq1wi0yydfh8l-ghc-8.10.4.drv»
nix-repl> pkgsStatic.buildPackages.ghc
«derivation /nix/store/qgp4692xsf4gjpm0ihjzq1wi0yydfh8l-ghc-8.10.4.drv»
nix-repl> pkgsStatic.buildPackages.haskell.compiler.integer-simple.ghc8104
«derivation /nix/store/7ys2bpnfvgn05pcqq0ma6dy5q2352imk-x86_64-unknown-linux-musl-ghc-8.10.4.drv»
nix-repl> pkgsStatic.buildPackages.haskell.compiler.ghc8104
«derivation /nix/store/62lbrqaqh68pa3bigd064midzsz922wb-x86_64-unknown-linux-musl-ghc-8.10.4.drv»
nix-repl> pkgsStatic.ghc              
«derivation /nix/store/62lbrqaqh68pa3bigd064midzsz922wb-x86_64-unknown-linux-musl-ghc-8.10.4.drv»
```

For `pkgsMusl` they are the same though (as you've explained above):

```nix
nix-repl> pkgsMusl.buildPackages.ghc
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»
nix-repl> pkgsMusl.buildPackages.haskell.compiler.ghc8104
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»
nix-repl> pkgsMusl.ghc                     
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»
nix-repl> pkgsMusl.haskell.compiler.ghc8104               
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»
```

Also, thanks for the pointers to `pkgsMusl` and `pkgsStatic` in `stage.nix`.

@nh2 Thanks for the clarification on pkgsMusl native compilation and pkgsStatic cross compilation.  That all makes complete sense.
