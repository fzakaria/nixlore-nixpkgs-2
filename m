From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 10:15:08 +0000
Message-ID: <121668.c832575359@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832575359
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there was an error, but the build was able to continue for some reason:

```
[30 of 50] Compiling Nix.Fresh        ( src/Nix/Fresh.hs, dist/build/Nix/Fresh.o, dist/build/Nix/Fresh.dyn_o )

src/Nix/Fresh.hs:72:10: error:
    Duplicate instance declarations:
      instance MonadAtomicRef (ST s) -- Defined at src/Nix/Fresh.hs:72:10
      instance [safe] MonadAtomicRef (ST s)
        -- Defined in ‘Control.Monad.Ref’
   |
72 | instance MonadAtomicRef (ST s) where
   |          ^^^^^^^^^^^^^^^^^^^^^
```

Looks like `MonadAtomicRef (ST s)` was defined twice.
