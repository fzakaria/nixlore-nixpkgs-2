From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Wed, 22 Dec 2021 04:05:42 +0000
Message-ID: <146770.c999269336@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#issuecomment-999269336
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Thanks for writing up this explanation!  I'm going to try to do a review of this.  Sorry for taking a long time to get to this review?

------------------------------------------------------------------

Here's one thing that I don't think I can use GitHub's UI to comment on:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 87d1cef5857..802038d4fcb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -44,6 +44,7 @@ self: super: {
   # enable using a local hoogle with extra packagages in the database
   # nix-shell -p "haskellPackages.hoogleLocal { packages = with haskellPackages; [ mtl lens ]; }"
   # $ hoogle server
+  # this is broken?
   hoogleLocal = { packages ? [] }: self.callPackage ./hoogle.nix { inherit packages; };
 
   # Needs older QuickCheck version
```

It looks like this `hoogleLocal` derivation is still passing `packages` to `./pkgs/development/haskell-modules/hoogle.nix`.  

I've never heard of this `hoogleLocal` derivation, and I've never seen anyone using it.  I'd be fine with just getting rid of it for now.    (Although I guess it might be sort of nice for someone that wants to easily use Hoogle.)

_edit_: Ah, looks like `hoogleWithPackages` introduced in this PR is effectively the same as `hoogleLocal`?
