From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: Add to top-level
Date: Thu, 12 May 2022 11:08:04 +0000
Message-ID: <169419.rc871250742@nixpkgs.nixlore.dev>
In-Reply-To: <169419.rc871230039@nixpkgs.nixlore.dev>
References: <169419@nixpkgs.nixlore.dev> <169419.rc871230039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169419#discussion_r871250742
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12831,6 +12831,8 @@ with pkgs;
>  
>    stylish-cabal = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-cabal;
>  
> +  lhs2tex = haskellPackages.lhs2tex;

Doublechecked:
```
~/build/nixpkgs $ nix-build -E 'with (import ./. {}); haskell.lib.compose.justStaticExecutables haskellPackages.lhs2tex'
/nix/store/b5hh19d2pd1qn6snpqlnazj4d0v3zp1i-lhs2tex-1.24
~/build/nixpkgs $ nix-build -E 'with (import ./. {}); haskellPackages.lhs2tex'
/nix/store/sq6djqzpys0h5rni3ipzya9gwc5pzqb0-lhs2tex-1.24
~/build/nixpkgs $ diff -Nur /nix/store/sq6djqzpys0h5rni3ipzya9gwc5pzqb0-lhs2tex-1.24 /nix/store/sq6djqzpys0h5rni3ipzya9gwc5pzqb0-lhs2tex-1.24
~/build/nixpkgs $ 
```
