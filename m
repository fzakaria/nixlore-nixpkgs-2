From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Wed, 22 Mar 2023 00:11:01 +0000
Message-ID: <222356.rc1144105069@nixpkgs.nixlore.dev>
In-Reply-To: <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
References: <222356@nixpkgs.nixlore.dev> <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222356#discussion_r1144105069
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17300,6 +17300,8 @@ with pkgs;
>  
>    global = callPackage ../development/tools/misc/global { };
>  
> +  glualint = haskell.lib.compose.justStaticExecutables haskellPackages.glualint;

Seems like uuagc-cabal doesn't support Cabal >= 3.8. We can work around this by using GHC 9.0 which ships Cabal 3.6.

To allow this you'd need to add an entry to `configuration-ghc-9.0.x.nix like that to disable the broken flag that doesn't ring true for that GHC version:

```nix
  uuagc-cabal = doDistribute (unmarkBroken super.uuagc-cabal);
```

and change this line to

```suggestion
  glualint = haskell.lib.compose.justStaticExecutables haskell.packages.ghc90.glualint;
```
