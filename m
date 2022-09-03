From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't link pandoc-types
Date: Sat, 03 Sep 2022 17:58:46 +0000
Message-ID: <189336.c1236172943@nixpkgs.nixlore.dev>
In-Reply-To: <189336@nixpkgs.nixlore.dev>
References: <189336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189336#issuecomment-1236172943
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's interesting.  I just copied your files locally, did:

```console
$ nix-shell -p "haskellPackages.ghcWithPackages (p: [p.pandoc p.pandoc-types])" -p cabal-install
```

And then from the shell did:

```console
$ cabal build
Warning: The package list for 'hackage.haskell.org' is 47 days old.
Run 'cabal update' to get the latest list of available packages.
Resolving dependencies...
Build profile: -w ghc-9.0.2 -O1
In order, the following will be built (use -v for more details):
 - cabal-pandoc-issue-0.1.0.0 (exe:cabal-pandoc-issue) (first run)
Configuring executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Preprocessing executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Building executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
[1 of 1] Compiling Main             ( Main.hs, /home/illabout/temp/pandoc-types-test/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pan
doc-issue/cabal-pandoc-issue-tmp/Main.o )
Linking /home/illabout/temp/pandoc-types-test/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue ...
$
```

As you can see, everything appears to be working correctly.  This is on 22.05 at c06d5fa9c60 on x86_64-linux.

I thought maybe it was a problem with `nixos-unstable`, so I also tried:

```console
$ nix-shell -p "haskellPackages.ghcWithPackages (p: [p.pandoc p.pandoc-types])" -p cabal-install -I nixpkgs=channel:nixos-unstable
```

And then did:

```console
$ rm -rf ~/.cabal/{packages,store}
$ cabal update
$ cabal build
Resolving dependencies...
Build profile: -w ghc-9.0.2 -O1
In order, the following will be built (use -v for more details):
 - cabal-pandoc-issue-0.1.0.0 (exe:cabal-pandoc-issue) (first run)
Configuring executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Preprocessing executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Building executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
[1 of 1] Compiling Main             ( Main.hs, /home/illabout/temp/pandoc-types-test/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pan
doc-issue/cabal-pandoc-issue-tmp/Main.o )
Linking /home/illabout/temp/pandoc-types-test/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue ...
```

Which also works.  This is on 2da64a81275.

So my best guess is that this is some problem on your system, but if you already tried `rm -rf ./dist-newstyle ~/.cabal`, I don't have a good idea what could be the problem you're seeing.
