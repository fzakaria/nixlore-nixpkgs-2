From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 18 Jul 2021 03:25:14 +0000
Message-ID: <130441.c881991263@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-881991263
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @sternenseemann The more I look into this, the more questions I end up having.

Here's two more questions:

1.  Why can I build something like:

    ```nix
    $ nix-build -A pkgsStatic.haskell.packages.integer-simple.ghc8104.hello
    /nix/store/gj51asyz7i4wxf5xj12lnnf8lpzk8371-hello-static-x86_64-unknown-linux-musl-1.0.0.2
    ```

    But I can't build the compiler:

    ```nix
    $ nix-build -A pkgsStatic.haskell.compiler.integer-simple.ghc8104
    error: assertion ((stdenv).targetPlatform == (stdenv).hostPlatform) failed at /home/illabout/git/nixpkgs/pkgs/development/compilers/ghc/8.10.2-binary.nix:15:1
    ```

    My guess is that this is because `pkgsStatic.haskell.compiler.integer-simple.ghc8104` would be trying to build a completely statically-linked GHC?  Whereas `pkgsStatic.haskell.packages.integer-simple.ghc8104.hello` is using a musl-enabled dynamically linked compiler to build a static library?

2.  In our Haskell compilers, it looks like there is some logic for deciding the boot GHC:

    https://github.com/NixOS/nixpkgs/blob/d352d407ee75199521c540fd21a9012d821214b2/pkgs/top-level/haskell-packages.nix#L70-L75

    What is this logic needed for? Why can't we just use `ghc8102BinaryMinimal` for everything?  I would think that the boot GHC doesn't make a big difference on the resulting GHC (as long as the boot GHC has some minimal functionality), but maybe this is incorrect?
