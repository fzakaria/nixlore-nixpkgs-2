From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Tue, 09 Nov 2021 09:41:48 +0000
Message-ID: <145128.c963978420@nixpkgs.nixlore.dev>
In-Reply-To: <145128@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#issuecomment-963978420
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering whether we should include the following change to fix ghcHEAD build on aarch64-darwin:

``` patch
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -128,7 +128,7 @@ in {
       llvmPackages = pkgs.llvmPackages_10;
     };
     ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
-      bootPkgs = packages.ghc901; # no binary yet
+      bootPkgs = packages.ghc921; # no binary yet
       inherit (buildPackages.python3Packages) sphinx;
       # Need to use apple's patched xattr until
       # https://github.com/xattr/xattr/issues/44 and
```

Is there a reason why stick to `ghc901`? @sternenseemann
