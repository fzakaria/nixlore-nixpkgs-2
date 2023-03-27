From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Mon, 27 Mar 2023 13:35:21 +0000
Message-ID: <223284.rc1149249989@nixpkgs.nixlore.dev>
In-Reply-To: <223284.patch.a7d4912c6a1e@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev> <223284.patch.a7d4912c6a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#discussion_r1149249989
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -142,11 +144,27 @@ self: super: {
> [...]
>    #
>    # Compilation failure workarounds
>    #
>  
> +  # Add missing Functor instance for Tuple2
> +  # https://github.com/haskell-foundation/foundation/pull/572
> +  foundation = pkgs.haskell.lib.overrideCabal (super.foundation) {
> +    patches = [

Use `haskell.lib.compose` (from scope) for consistency. Dedicated function for this task available:

```suggestion
  foundation = appendPatches [
```
