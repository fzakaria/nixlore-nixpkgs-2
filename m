From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Thu, 20 May 2021 07:52:42 +0000
Message-ID: <123682.rc635859612@nixpkgs.nixlore.dev>
In-Reply-To: <123682.patch.471399b7729c@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev> <123682.patch.471399b7729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#discussion_r635859612
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -259,8 +259,18 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }));
>  
> -  # Patch to consider NIX_GHC just like xmonad does
> -  dyre = appendPatch super.dyre ./patches/dyre-nix.patch;
> +  dyre =
> +    appendPatch
> +      # dyre's tests appear to be trying to directly call GHC.

Would it be possible to set `NIX_GHC` in the build phase also? I. e.

```nix
overrideCabal super.dyre (drv: { NIX_GHC = self.ghc.withPackages (p: [ /* … */ ]); /* … */ })
```
