From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Wed, 23 Sep 2020 19:36:15 +0000
Message-ID: <98265.r494987198@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#pullrequestreview-494987198
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think that PR actually helps. I have applied this patch to a current version of `master`

~~~
--- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl ];
   propagatedBuildInputs = stdenv.lib.optionals useLLVM [ llvmPackages.llvm ];
 
+  dontStrip = true;
+
   # Cannot patchelf beforehand due to relative RPATHs that anticipate
   # the final install location/
   ${libEnvVar} = libPath;
~~~

and then tried to build `pandoc`, but without success. The build of `ghc-8.6.5-binary` now succeeds, but it fails quickly trying to build `hscolour`:

~~~
[ 1 of 16] Compiling Language.Haskell.HsColour.Classify ( Language/Haskell/HsColour/Classify.hs, dist/build/Language/Haskell/HsColour/Classify.o )
/nix/store/k832pghqg9z887j8py47ddhwzrn4yj1f-stdenv-linux/setup: line 1302:   226 Bus error               (core dumped) ./Setup build
builder for '/nix/store/a4b1pcyf3js8dlsfaigafdkffwvycmr3-hscolour-1.24.4.drv' failed with exit code 135
cannot build derivation '/nix/store/ldnrk1wbwk93c938sw16zj9q4gnyv12c-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hjljkfwkd4bki9lzn9yx61xc54ypf17z-ghc-8.10.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hjljkfwkd4bki9lzn9yx61xc54ypf17z-ghc-8.10.2.drv' failed
~~~

The same thing happens when trying to compile pandoc with `ghc-8.8.4` with that patch applied.

EDIT: For what it's worth, I tried that build on a Raspberry Pi 4b running `nixos-unstable`.
