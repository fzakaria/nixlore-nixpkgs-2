From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs: misc fixes
Date: Tue, 09 May 2023 08:58:56 +0000
Message-ID: <230673.rc1188342727@nixpkgs.nixlore.dev>
In-Reply-To: <230673.patch.92d0ae8f5ae8@nixpkgs.nixlore.dev>
References: <230673@nixpkgs.nixlore.dev> <230673.patch.92d0ae8f5ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230673#discussion_r1188342727
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1604,6 +1604,7 @@ self: super: {
>    # Also, we need QuickCheck-2.14.x to build the test suite, which isn't easy in LTS-16.x.
>    # So let's not go there and just disable the tests altogether.
>    hspec-core = dontCheck super.hspec-core;
> +  hspec-core_2_7_10 = dontCheck super.hspec-core_2_7_10;

This will make the regular package set also test this (for an ordinary GHC) which is neat for regression testing.

```suggestion
  hspec-core_2_7_10 = doDistribute (dontCheck super.hspec-core_2_7_10);
```
