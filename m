From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: pretty-simple static cross build broken
Date: Tue, 25 May 2021 00:48:36 +0000
Message-ID: <124284.c847449511@nixpkgs.nixlore.dev>
In-Reply-To: <124284@nixpkgs.nixlore.dev>
References: <124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124284#issuecomment-847449511
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pretty-simple` also fails to build in `pkgsStatic`:

```
$ nix-build -A pkgsStatic.haskellPackages.pretty-simple
these derivations will be built:
  /nix/store/3n72nymdzdmkdih26pchgslh3xw3xxvi-pretty-simple-4.0.0.0-x86_64-unknown-linux-musl.drv
building '/nix/store/3n72nymdzdmkdih26pchgslh3xw3xxvi-pretty-simple-4.0.0.0-x86_64-unknown-linux-musl.drv'...
...
Building library for pretty-simple-4.0.0.0..
[1 of 7] Compiling Text.Pretty.Simple.Internal.Color ( src/Text/Pretty/Simple/Internal/Color.hs, dist/build/Text/Pretty/Simple/Internal/Color.o, dist/build/Text/Pretty/Simple/Internal/Color.
dyn_o )
[2 of 7] Compiling Text.Pretty.Simple.Internal.Expr ( src/Text/Pretty/Simple/Internal/Expr.hs, dist/build/Text/Pretty/Simple/Internal/Expr.o, dist/build/Text/Pretty/Simple/Internal/Expr.dyn_
o )
[3 of 7] Compiling Text.Pretty.Simple.Internal.ExprParser ( src/Text/Pretty/Simple/Internal/ExprParser.hs, dist/build/Text/Pretty/Simple/Internal/ExprParser.o, dist/build/Text/Pretty/Simple/
Internal/ExprParser.dyn_o )
attempting to use module ‘pretty-simple-4.0.0.0-7XPG9KFSjjE3sIrbReVEek:Text.Pretty.Simple.Internal.Expr’ (src/Text/Pretty/Simple/Internal/Expr.hs) which is not loaded
builder for '/nix/store/3n72nymdzdmkdih26pchgslh3xw3xxvi-pretty-simple-4.0.0.0-x86_64-unknown-linux-musl.drv' failed with exit code 1
error: build of '/nix/store/3n72nymdzdmkdih26pchgslh3xw3xxvi-pretty-simple-4.0.0.0-x86_64-unknown-linux-musl.drv' failed
```

This is run on commit 34de748dbf645.

Maybe @sternenseemann or @rnhmjoj would have some idea of what is happening here.
