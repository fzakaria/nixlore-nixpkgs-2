From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error on master related to Cachix
Date: Sat, 21 Nov 2020 09:29:15 +0000
Message-ID: <104475.c731553907@nixpkgs.nixlore.dev>
In-Reply-To: <104475@nixpkgs.nixlore.dev>
References: <104475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104475#issuecomment-731553907
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just sticking a `doDistribute` in pkgs/top-level/all-packages.nix fixes the eval
```diff
-  cachix = haskell.lib.justStaticExecutables (haskell.lib.unmarkBroken haskell.packages.ghc883.cachix);
+  cachix = haskell.lib.justStaticExecutables (haskell.lib.doDistribute (haskell.lib.unmarkBroken haskell.packages.ghc883.cachix));
```
