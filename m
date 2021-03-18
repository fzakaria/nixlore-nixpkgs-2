From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.6.0
Date: Thu, 18 Mar 2021 10:00:46 +0000
Message-ID: <116697.c801789381@nixpkgs.nixlore.dev>
In-Reply-To: <116697@nixpkgs.nixlore.dev>
References: <116697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-801789381
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a curl issue what was not resolved by adding curl in a bunch of places

Edit: ah, I see https://github.com/JuliaLang/julia/pull/37340

```diff
diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
index a523336b7b9..5ac0b896c02 100644
--- a/pkgs/development/compilers/julia/1.5.nix
+++ b/pkgs/development/compilers/julia/1.5.nix
@@ -18,9 +18,10 @@ with lib;

 let
   majorVersion = "1";
-  minorVersion = "5";
-  maintenanceVersion = "3";
-  src_sha256 = "sha256:0jds8lrhk4hfdv7dg5p2ibzin9ivga7wrx7zwcmz6dqp3x792n1i";
+  minorVersion = "6";
+  maintenanceVersion = "0-rc3";
+  url = "https://github.com/JuliaLang/julia/releases/download/v1.6.0-rc3/julia-1.6.0-rc3-full.tar.gz";
+  src_sha256 = "sha256-VhQrs19jYQY+Xd2jEwiCNYoOpOi+3eBKrLuuimKDwlU=";
   version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
 in

@@ -62,10 +63,10 @@ stdenv.mkDerivation rec {
   buildInputs = [
     arpack fftw fftwSinglePrec libgit2 libunwind mpfr
     pcre2.dev blas lapack openlibm openspecfun readline utf8proc
-    zlib
+    zlib curl
   ] ++ lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];

-  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which cmake ];
+  nativeBuildInputs = [ gfortran m4 makeWrapper patchelf perl python2 which cmake curl ];

   makeFlags =
     let
@@ -116,7 +117,7 @@ stdenv.mkDerivation rec {

   LD_LIBRARY_PATH = makeLibraryPath [
     arpack fftw fftwSinglePrec libgit2 mpfr blas openlibm
-    openspecfun pcre2 lapack
+    openspecfun pcre2 lapack curl
   ];

   # Julia's tests require read/write access to $HOME
   ```
   
   https://gist.github.com/aaronjanse/aab710f27ca5fb60b5018cff532b6d61
