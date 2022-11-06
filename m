From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackages.RNifti: fix build
Date: Sun, 06 Nov 2022 22:16:32 +0000
Message-ID: <199914.patch.1249b0867681@nixpkgs.nixlore.dev>
In-Reply-To: <199914@nixpkgs.nixlore.dev>
References: <199914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199914/commits/1249b086768178bfaadfc1b9ff61881f2f2c4d64
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        |  4 ---
 .../r-modules/patches/RNifti.patch            | 33 -------------------
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/RNifti.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5607e18cc944..7571c81ac32c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1324,10 +1324,6 @@ let
     Rhdf5lib = old.Rhdf5lib.overrideDerivation (attrs: {
       propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.hdf5.dev ];
     });
-
-    RNifti = old.RNifti.overrideDerivation (attrs: {
-      patches = [ ./patches/RNifti.patch ];
-    });
   };
 in
   self
diff --git a/pkgs/development/r-modules/patches/RNifti.patch b/pkgs/development/r-modules/patches/RNifti.patch
deleted file mode 100644
index e8f3561e7508..000000000000
--- a/pkgs/development/r-modules/patches/RNifti.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 05e8a1e..2dcde81 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -17,16 +17,5 @@ CXXFLAGS=`"${R_HOME}/bin/R" CMD config CXXFLAGS`
- CPPFLAGS=`"${R_HOME}/bin/R" CMD config CPPFLAGS`
- LDFLAGS=`"${R_HOME}/bin/R" CMD config LDFLAGS`
- 
--# Checks for libraries.
--ZLIB_FLAGS="-Izlib"
--ZLIB_OBJECTS=`ls -1 src/zlib/*.c | sed 's/^src\///' | sed 's/\\.c$/\\.o/'`
--AC_SEARCH_LIBS([inflate], [z], [
--    ZLIB_FLAGS=""
--    ZLIB_OBJECTS=""
--])
--
--AC_SUBST(ZLIB_FLAGS)
--AC_SUBST(ZLIB_OBJECTS)
--
- AC_CONFIG_FILES([src/Makevars])
- AC_OUTPUT
-diff --git a/src/Makevars.in b/src/Makevars.in
-index 77da572..358cc1d 100644
---- a/src/Makevars.in
-+++ b/src/Makevars.in
-@@ -1,5 +1,5 @@
--PKG_CPPFLAGS = -DNDEBUG -DHAVE_ZLIB -DUSING_R -DRNIFTI_NIFTILIB_DEDUPLICATE -I../inst/include @ZLIB_FLAGS@
-+PKG_CPPFLAGS = -DNDEBUG -DHAVE_ZLIB -DUSING_R -DRNIFTI_NIFTILIB_DEDUPLICATE -I../inst/include
- PKG_LIBS = @LIBS@
- 
- NIFTI_OBJECTS = znzlib/znzlib.o niftilib/nifti1_io.o niftilib/nifti2_io.o
--OBJECTS = main.o zzz.o @ZLIB_OBJECTS@ $(NIFTI_OBJECTS)
-+OBJECTS = main.o zzz.o $(NIFTI_OBJECTS)
