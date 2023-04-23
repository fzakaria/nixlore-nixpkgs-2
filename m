From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Sun, 23 Apr 2023 12:56:49 +0000
Message-ID: <227690.rc1174576651@nixpkgs.nixlore.dev>
In-Reply-To: <227690.patch.355cb4ce6bbc@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev> <227690.patch.355cb4ce6bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#discussion_r1174576651
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -260,14 +260,20 @@ self: super: builtins.intersectAttrs super {
>    heist = addTestToolDepend pkgs.pandoc super.heist;
>  
>    # https://github.com/NixOS/cabal2nix/issues/136 and https://github.com/NixOS/cabal2nix/issues/216
> -  gio = disableHardening ["fortify"] (addPkgconfigDepend pkgs.glib (addBuildTool self.buildHaskellPackages.gtk2hs-buildtools super.gio));
> +  gio = lib.foldr (a : b : a b) super.gio

```suggestion
  gio = lib.pipe super.gio
```
