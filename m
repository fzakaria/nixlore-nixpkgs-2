From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: Add to top-level
Date: Thu, 12 May 2022 10:43:13 +0000
Message-ID: <169419.rc871230039@nixpkgs.nixlore.dev>
In-Reply-To: <169419.patch.a5e1534e53a7@nixpkgs.nixlore.dev>
References: <169419@nixpkgs.nixlore.dev> <169419.patch.a5e1534e53a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169419#discussion_r871230039
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12831,6 +12831,8 @@ with pkgs;
>  
>    stylish-cabal = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-cabal;
>  
> +  lhs2tex = haskellPackages.lhs2tex;

This will reduce the closure size of the package and actually give us a benefit in exposing it top level.

```suggestion
  lhs2tex = haskell.lib.compose.justStaticExecutables haskellPackages.lhs2tex;
```
