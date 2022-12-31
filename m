From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] urbit: resolve multiple reviewer comments
Date: Sat, 31 Dec 2022 11:16:57 +0000
Message-ID: <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/0c41362df9c91b2f84fe9f8218363c4ecc11ed82
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix            | 95 +++++++++++++-------------
 pkgs/misc/urbit/ent.nix                | 15 +++-
 pkgs/misc/urbit/ivory-header.nix       | 29 +++-----
 pkgs/misc/urbit/libaes_siv/default.nix | 28 ++++++--
 pkgs/misc/urbit/murmur3.nix            | 23 +++++--
 pkgs/misc/urbit/softfloat3.nix         | 23 +++++--
 pkgs/misc/urbit/sources.nix            | 27 --------
 pkgs/misc/urbit/urcrypt.nix            | 23 +++++--
 8 files changed, 147 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/misc/urbit/sources.nix

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index e4989ad53e5d..f076272b4d00 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,5 +1,5 @@
 { lib
-, callPackage
+, pkgs
 , fetchFromGitHub
 , curlMinimal
 , openssl
@@ -17,60 +17,61 @@
     hash = "sha256-YHl4aPJglUIQ6mrLWSUU7gNJn9DjeCwNBCCUkDfX2iw=";
   };
 
-  fetchGitHubLFS = callPackage ./fetch-github-lfs.nix {};
+  callPackage = lib.callPackageWith ( pkgs // urbitPackages);
 
-  sources = callPackage ./sources.nix {};
+  urbitPackages = {
 
-  ca-bundle = callPackage ./ca-bundle.nix {};
+    fetchGitHubLFS = callPackage ./fetch-github-lfs.nix {};
 
-  ent = callPackage ./ent.nix {
-    inherit urbit-src;
-  };
+    ca-bundle = callPackage ./ca-bundle.nix {};
 
-  libaes_siv = callPackage ./libaes_siv {
-    inherit sources;
-  };
+    ent = callPackage ./ent.nix {
+      inherit urbit-src;
+    };
 
-  murmur3 = callPackage ./murmur3.nix {
-    inherit sources;
-  };
+    libaes_siv = callPackage ./libaes_siv {};
 
-  ivory-header = callPackage ./ivory-header.nix {
-    inherit urbit-src;
-    inherit fetchGitHubLFS;
-  };
+    murmur3 = callPackage ./murmur3.nix {};
 
-  softfloat3 = callPackage ./softfloat3.nix {
-    inherit sources;
-  };
+    ivory-header = callPackage ./ivory-header.nix {
+      inherit urbit-src;
+    };
+
+    softfloat3 = callPackage ./softfloat3.nix {};
 
-  h2o-stable = h2o.overrideAttrs (_attrs: {
-    version = sources.h2o.rev;
-    src = sources.h2o;
-    outputs = [ "out" "dev" "lib" ];
-    meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  });
-
-  libsigsegv_patched = libsigsegv.overrideAttrs (attrs: {
-    patches = (lib.lists.optionals (attrs.patches != null) attrs.patches) ++ [
-      ./libsigsegv/disable-stackvma_fault-linux-arm.patch
-      ./libsigsegv/disable-stackvma_fault-linux-i386.patch
-    ];
-  });
-
-  lmdb_patched = lmdb.overrideAttrs (attrs: {
-    patches =
-      attrs.patches or [] ++ lib.optionals stdenv.isDarwin [
-        ./lmdb/darwin-fsync.patch
+    h2o-stable = h2o.overrideAttrs (_attrs: {
+      version = "v2.2.6";
+      src = fetchFromGitHub {
+        owner = "h2o";
+        repo = "h2o";
+        rev = "v2.2.6";
+        sha256 = "0qni676wqvxx0sl0pw9j0ph7zf2krrzqc1zwj73mgpdnsr8rsib7";
+      };
+      outputs = [ "out" "dev" "lib" ];
+      meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    });
+
+    libsigsegv_patched = libsigsegv.overrideAttrs (oldAttrs: {
+      patches = (lib.lists.optionals (oldAttrs.patches != null) oldAttrs.patches) ++ [
+        ./libsigsegv/disable-stackvma_fault-linux-arm.patch
+        ./libsigsegv/disable-stackvma_fault-linux-i386.patch
       ];
-  });
+    });
 
-  urbit = callPackage ./urbit.nix {
-    inherit urbit-src libsigsegv_patched curlMinimal h2o-stable lmdb_patched;
-    inherit ent ca-bundle ivory-header murmur3 softfloat3 urcrypt;
-  };
-  urcrypt = callPackage ./urcrypt.nix {
-    inherit urbit-src;
-    inherit libaes_siv;
+    lmdb_patched = lmdb.overrideAttrs (oldAttrs: {
+      patches =
+        oldAttrs.patches or [] ++ lib.optionals stdenv.isDarwin [
+          ./lmdb/darwin-fsync.patch
+        ];
+    });
+
+    urbit = callPackage ./urbit.nix {
+      inherit urbit-src;
+    };
+
+    urcrypt = callPackage ./urcrypt.nix {
+      inherit urbit-src;
+    };
   };
-in urbit
+
+in urbitPackages.urbit
diff --git a/pkgs/misc/urbit/ent.nix b/pkgs/misc/urbit/ent.nix
index 4d4e7230ae55..adfb38f8fc3f 100644
--- a/pkgs/misc/urbit/ent.nix
+++ b/pkgs/misc/urbit/ent.nix
@@ -1,7 +1,8 @@
-{ urbit-src, lib, stdenv, enableParallelBuilding ? true }:
+{ urbit-src, lib, stdenv }:
 
 stdenv.mkDerivation {
-  name = "ent";
+  pname = "ent";
+  version = urbit-src.rev;
   src = lib.cleanSource "${urbit-src}/pkg/ent";
 
   postPatch = ''
@@ -10,5 +11,13 @@ stdenv.mkDerivation {
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  inherit enableParallelBuilding;
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Cross-platform wrapper around getentropy";
+    homepage = "https://github.com/urbit/urbit";
+    license = lib.licenses.free;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.unix;
+  };
 }
diff --git a/pkgs/misc/urbit/ivory-header.nix b/pkgs/misc/urbit/ivory-header.nix
index bec329ee5baa..52a1803b8246 100644
--- a/pkgs/misc/urbit/ivory-header.nix
+++ b/pkgs/misc/urbit/ivory-header.nix
@@ -1,25 +1,14 @@
-{ urbit-src, lib, stdenvNoCC, fetchGitHubLFS, curl, xxd }:
-
-let
+{ urbit-src
+, runCommandLocal
+, fetchGitHubLFS
+, xxd
+}: let
   lfs = fetchGitHubLFS {
     src = /.
       + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill";
   };
-in stdenvNoCC.mkDerivation {
-  name = "ivory-header";
-  src = lfs;
-  nativeBuildInputs = [ xxd ];
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    file=u3_Ivory.pill
-
-    header "writing $file"
-
+in runCommandLocal "ivory-header" {} ''
     mkdir -p $out/include
-    cat $src > $file
-    xxd -i $file > $out/include/ivory_impl.h
-  '';
-
-  preferLocalBuild = true;
-}
+    cat ${lfs} > u3_Ivory.pill
+    ${xxd}/bin/xxd -i u3_Ivory.pill > $out/include/ivory_impl.h
+  ''
diff --git a/pkgs/misc/urbit/libaes_siv/default.nix b/pkgs/misc/urbit/libaes_siv/default.nix
index 287083351219..c34575d9eca8 100644
--- a/pkgs/misc/urbit/libaes_siv/default.nix
+++ b/pkgs/misc/urbit/libaes_siv/default.nix
@@ -1,9 +1,19 @@
-{ stdenv, sources, cmake, openssl, enableParallelBuilding ? true }:
-
+{ stdenv
+, lib
+, cmake
+, openssl
+, fetchFromGitHub
+}:
 stdenv.mkDerivation {
-  name = "libaes_siv";
-  version = sources.libaes_siv.rev;
-  src = sources.libaes_siv;
+  pname = "libaes_siv";
+  version = "9681279cfaa6e6399bb7ca3afbbc27fc2e19df4b";
+  src = fetchFromGitHub {
+    owner = "dfoxfranke";
+    repo = "libaes_siv";
+    rev = "9681279cfaa6e6399bb7ca3afbbc27fc2e19df4b";
+    sha256 = "1g4wy0m5wpqx7z6nillppkh5zki9fkx9rdw149qcxh7mc5vlszzi";
+  };
+
   patches = [ ./cmakefiles_static.patch ];
 
   nativeBuildInputs = [ cmake ];
@@ -13,5 +23,11 @@ stdenv.mkDerivation {
     "-DBUILD_SHARED_LIBS=OFF"
   ];
 
-  inherit enableParallelBuilding;
+  meta = {
+    description = "An RFC5297-compliant C implementation of AES-SIV";
+    homepage = "https://github.com/dfoxfranke/libaes_siv";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.unix;
+  };
 }
diff --git a/pkgs/misc/urbit/murmur3.nix b/pkgs/misc/urbit/murmur3.nix
index abac84c95c6b..cd18664d31a0 100644
--- a/pkgs/misc/urbit/murmur3.nix
+++ b/pkgs/misc/urbit/murmur3.nix
@@ -1,9 +1,16 @@
-{ stdenv, sources }:
-
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
 stdenv.mkDerivation {
   pname = "murmur3";
-  version = sources.murmur3.rev;
-  src = sources.murmur3;
+  version = "71a75d57ca4e7ca0f7fc2fd84abd93595b0624ca";
+  src = fetchFromGitHub {
+    owner = "urbit";
+    repo = "murmur3";
+    rev = "71a75d57ca4e7ca0f7fc2fd84abd93595b0624ca";
+    sha256 = "0k7jq2nb4ad9ajkr6wc4w2yy2f2hkwm3nkbj2pklqgwsg6flxzwg";
+  };
 
   buildPhase = ''
     $CC -fPIC -O3 -o murmur3.o -c $src/murmur3.c
@@ -14,4 +21,12 @@ stdenv.mkDerivation {
     $AR rcs $out/lib/libmurmur3.a murmur3.o
     cp $src/*.h $out/include/
   '';
+
+  meta = {
+    description = "C port of Murmur3 hash";
+    homepage = "https://github.com/urbit/murmur3";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.unix;
+  };
 }
diff --git a/pkgs/misc/urbit/softfloat3.nix b/pkgs/misc/urbit/softfloat3.nix
index 4b45b7b55a45..ef3533295776 100644
--- a/pkgs/misc/urbit/softfloat3.nix
+++ b/pkgs/misc/urbit/softfloat3.nix
@@ -1,9 +1,17 @@
-{ stdenv, sources, enableParallelBuilding ? true }:
+{ stdenv
+, lib
+, fetchFromGitHub
+}:
 
 stdenv.mkDerivation {
   pname = "softfloat3";
-  version = sources.softfloat3.rev;
-  src = sources.softfloat3;
+  version = "ec4c7e31b32e07aad80e52f65ff46ac6d6aad986";
+  src = fetchFromGitHub {
+    owner = "urbit";
+    repo = "berkeley-softfloat-3";
+    rev = "ec4c7e31b32e07aad80e52f65ff46ac6d6aad986";
+    sha256 = "1lz4bazbf7lns1xh8aam19c814a4n4czq5xsq5rmi9sgqw910339";
+  };
 
   postPatch = ''
     for f in $(find build -type f -name 'Makefile'); do
@@ -23,6 +31,11 @@ stdenv.mkDerivation {
     cp softfloat.a $out/lib/libsoftfloat3.a
   '';
 
-  inherit enableParallelBuilding;
+  meta = {
+    description = "C implementation of binary floating-point";
+    homepage = "https://github.com/urbit/berkeley-softfloat-3";
+    license = lib.licenses.free;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.unix;
+  };
 }
-
diff --git a/pkgs/misc/urbit/sources.nix b/pkgs/misc/urbit/sources.nix
deleted file mode 100644
index 3fd114ab17da..000000000000
--- a/pkgs/misc/urbit/sources.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ fetchFromGitHub }: {
-  h2o = fetchFromGitHub {
-    owner = "h2o";
-    repo = "h2o";
-    rev = "v2.2.6";
-    sha256 = "0qni676wqvxx0sl0pw9j0ph7zf2krrzqc1zwj73mgpdnsr8rsib7";
-  };
-  libaes_siv = fetchFromGitHub {
-    owner = "dfoxfranke";
-    repo = "libaes_siv";
-    rev = "9681279cfaa6e6399bb7ca3afbbc27fc2e19df4b";
-    sha256 = "1g4wy0m5wpqx7z6nillppkh5zki9fkx9rdw149qcxh7mc5vlszzi";
-  };
-  murmur3 = fetchFromGitHub {
-    owner = "urbit";
-    repo = "murmur3";
-    rev = "71a75d57ca4e7ca0f7fc2fd84abd93595b0624ca";
-    sha256 = "0k7jq2nb4ad9ajkr6wc4w2yy2f2hkwm3nkbj2pklqgwsg6flxzwg";
-  };
-  softfloat3 = fetchFromGitHub {
-    owner = "urbit";
-    repo = "berkeley-softfloat-3";
-    rev = "ec4c7e31b32e07aad80e52f65ff46ac6d6aad986";
-    sha256 = "1lz4bazbf7lns1xh8aam19c814a4n4czq5xsq5rmi9sgqw910339";
-  };
-
-}
diff --git a/pkgs/misc/urbit/urcrypt.nix b/pkgs/misc/urbit/urcrypt.nix
index d4d4624c82e0..a4e7d6143ce5 100644
--- a/pkgs/misc/urbit/urcrypt.nix
+++ b/pkgs/misc/urbit/urcrypt.nix
@@ -1,9 +1,16 @@
-{ urbit-src, stdenv, autoreconfHook, pkgconfig
-, libaes_siv, openssl, secp256k1
+{ lib
+, urbit-src
+, stdenv
+, autoreconfHook
+, pkgconfig
+, libaes_siv
+, openssl
+, secp256k1
 }:
 
 stdenv.mkDerivation rec {
-  name = "urcrypt";
+  pname = "urcrypt";
+  version = urbit-src.rev;
   src  = "${urbit-src}/pkg/urcrypt";
 
   # XX why are these required for darwin?
@@ -12,6 +19,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [ autoreconfHook pkgconfig ];
 
-  propagatedBuildInputs =
+  buildInputs =
     [ openssl secp256k1 libaes_siv ];
+
+  meta = {
+    description = "A library of cryptography routines used by urbit jets";
+    homepage = "https://github.com/urbit/urbit";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.unix;
+  };
 }
