From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build fortran programs that link to HDF5-fortran
Date: Sat, 12 Aug 2023 17:19:54 +0000
Message-ID: <248503.c1676015705@nixpkgs.nixlore.dev>
In-Reply-To: <248503@nixpkgs.nixlore.dev>
References: <248503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248503#issuecomment-1676015705
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fortran dev either but this worked (using libraries from `h5fc -show`):

```diff
diff --git a/default.nix b/default.nix
index 5fc7fe0..432e2ba 100644
--- a/default.nix
+++ b/default.nix
@@ -16,7 +16,8 @@ stdenv.mkDerivation {
   # NIX_LDFLAGS = "-lhdf5 -L${hdf5-fortran.dev}/include";
   # NIX_DEBUG = 1;
   buildPhase = ''
-    gfortran -I${hdf5-fortran}/lib -I${hdf5-fortran.dev}/include -lhdf5 -o main main.f90 
+    gfortran -L${hdf5-fortran}/lib -I${hdf5-fortran.dev}/include -lhdf5hl_fortran -lhdf5_hl -lhdf5_fortran -lhdf5 -lz -ldl -lm -o main main.f90
+
   '';
   # FFLAGS = [ "-std=legacy" "-fPIC" ];
   # FCFLAGS = [ "-std=legacy" "-fPIC" ];
```
