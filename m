From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build under aarch64 Darwin
Date: Fri, 01 Oct 2021 08:48:25 +0000
Message-ID: <140041.c932042811@nixpkgs.nixlore.dev>
In-Reply-To: <140041@nixpkgs.nixlore.dev>
References: <140041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140041#issuecomment-932042811
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Reported via email by a Nix user without a GitHub account.
> 
> I would suggest opening an issue [upstream](https://github.com/opencollab/arpack-ng) but I guess that's not an option.

Perhaps, but it seems peculiar that the user "is not able to compile a simple test program" - as if there's a bug in our `gfortran` compiler . Related issues: https://github.com/NixOS/nixpkgs/issues/46044 https://github.com/NixOS/nixpkgs/issues/27218

Perhaps the user should try this edit to Nixpkgs:

```diff
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index c53485f5dea..c25c34307a8 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -30503,7 +30503,9 @@ with pkgs;
 
   amd-libflame = callPackage ../development/libraries/science/math/amd-libflame { };
 
-  arpack = callPackage ../development/libraries/science/math/arpack { };
+  arpack = callPackage ../development/libraries/science/math/arpack {
+    stdenv = gccStdenv;
+  };
 
   blas = callPackage ../build-support/alternatives/blas { };
 
```

So even on Darwin the compiler that will be used will be gcc, to play nicely with gfortran.
