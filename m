From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.text-format: fix GHC 9.2 build
Date: Mon, 08 Aug 2022 04:31:36 +0000
Message-ID: <185622.rc939814401@nixpkgs.nixlore.dev>
In-Reply-To: <185622.patch.585671427ea3@nixpkgs.nixlore.dev>
References: <185622@nixpkgs.nixlore.dev> <185622.patch.585671427ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185622#discussion_r939814401
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2622,4 +2622,9 @@ in {
>    purescript-ast = purescriptStOverride super.purescript-ast;
>  
>    purenix = purescriptStOverride super.purenix;
> +
> +  text-format = appendPatch (fetchpatch {

```suggestion
  # Needs update for ghc-9:
  # https://github.com/haskell/text-format/issues/27
  text-format = appendPatch (fetchpatch {
```
