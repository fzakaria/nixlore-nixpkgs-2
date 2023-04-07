From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mrustc: 0.9 -> 0.10
Date: Fri, 07 Apr 2023 01:16:55 +0000
Message-ID: <224970.c1499816007@nixpkgs.nixlore.dev>
In-Reply-To: <224970@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970#issuecomment-1499816007
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That linker error is a libstdc++ version mismatch, fixed by removing the stdenv gcc 10 override in top-level. (I think this override was added by tooling during the gcc 10 -> 11 bump and not actually tested.)

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15928,7 +15928,6 @@ with pkgs;
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix {
-    stdenv = gcc10StdenvCompat;
     openssl = openssl_1_1;
   };
 
```

That allows the rustc build by mrustc to succeed, but then mrustc fails to build cargo with an error when it encounters the `global_asm` macro. Interestingly, this is fixed by switching to an in-tree build of minicargo. I suppose there is some issue with the `--manifest-overrides` arg when using a system-installed minicargo, because any global_asm usage should be disabled by rustc-1.54.0-overrides.toml. (I'd like to look into this, but I suppose it's not a big deal if it gets rebuilt, since minicargo is very quick to compile and the vast majority of build time is spent on the actual rustc/cargo bootstrap stages.)

```diff
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     # Use shared mrustc/minicargo/llvm instead of rebuilding them
     "MRUSTC=${mrustc}/bin/mrustc"
-    "MINICARGO=${mrustc-minicargo}/bin/minicargo"
+    #"MINICARGO=${mrustc-minicargo}/bin/minicargo"
     "LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
     "RUSTC_TARGET=${rust.toRustTarget stdenv.targetPlatform}"
   ];
@@ -89,6 +89,7 @@ stdenv.mkDerivation rec {
     export OUTDIR_SUF=-${rustcVersion}
     export RUSTC_VERSION=${rustcVersion}
     export MRUSTC_TARGET_VER=${mrustcTargetVersion}
+    export MRUSTC_PATH=${mrustc}/bin/mrustc
 
     echo minicargo.mk: libs
     make -f minicargo.mk "''${flagsArray[@]}" LIBS
```

After applying both of those changes to your PR, mrustc-bootstrap finished successfully.
