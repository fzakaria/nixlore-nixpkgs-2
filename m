From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lambdabot: apply upstream patches for GHC 9.0.2 support
Date: Tue, 22 Mar 2022 11:12:46 +0000
Message-ID: <165014.rc832051198@nixpkgs.nixlore.dev>
In-Reply-To: <165014.patch.9b2781de3544@nixpkgs.nixlore.dev>
References: <165014@nixpkgs.nixlore.dev> <165014.patch.9b2781de3544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165014#discussion_r832051198
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2372,6 +2372,27 @@ self: super: {
> [...]
> +    revision = "0";
> +    editedCabalFile = "sha256-17uKoAt7bCG3XB2iwi8udOyuci+go/gH1XbxmM3dPoc=";
> +  }) super.misfortune);
> +
> +  # GHC 9 support https://github.com/lambdabot/dice/pull/2
> +  dice = appendPatch ./patches/dice-ghc9.patch (overrideCabal (drv: {
> +    revision = "0";
> +    editedCabalFile = "sha256-Ydw9YiNZ8V0naHjfYhE1m5P7M45wZQu4iTZ5ycf4X4c=";

To get the original cabal file.

```suggestion
    revision = null;
    editedCabalFile = null;
```
