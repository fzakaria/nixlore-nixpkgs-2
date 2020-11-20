From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 06:05:45 +0000
Message-ID: <104349.c730873499@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730873499
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A potential fix is having something which respects flags which have been explicitly set in your mkDerivation override, for example flipping the arguments to `//` :

```nix
          args: hprev.mkDerivation ({
            doCheck = false;
            doBenchmark = false;
            doHoogle = false;
            doHaddock = false;
            enableLibraryProfiling = false;
            enableExecutableProfiling = false;
          } // args);
```

and setting `doCheck = true;` in the call to `shellFor` in `shell.nix`. This is pretty nasty though because the `hlib.doCheck` is still being ignored. Not to mention that this doesn't stop anyone else from bumping into this. 

I think it's quite safe to always pass `doCheck` to `mkDerivation` in `make-package-set.nix` as test dependencies won't make it into `cabalDepsForSelected` if that package has had tests disabled.

I've not tested this or anything so it could all be wrong!
