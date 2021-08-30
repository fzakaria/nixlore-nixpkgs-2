From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Mon, 30 Aug 2021 15:41:41 +0000
Message-ID: <136107.c908449960@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-908449960
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on postgresql, I've got this patch:
```patch
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 1f9a1ffc018..ade23e047e0 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -4,10 +4,11 @@ let
       # dependencies
       { stdenv, lib, fetchurl, makeWrapper
       , glibc, zlib, readline, openssl, icu, systemd, libossp_uuid
-      , pkg-config, libxml2, tzdata
+      , pkg-config, libxml2, tzdata, llvmPackages_10
 
       # This is important to obtain a version of `libpq` that does not depend on systemd.
-      , enableSystemd ? (lib.versionAtLeast version "9.6" && !stdenv.isDarwin)
+      , enableSystemd ? (!stdenv.hostPlatform.isStatic &&
+                        (lib.versionAtLeast version "9.6" && !stdenv.isDarwin))
       , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic, libkrb5
 
 
@@ -23,8 +24,26 @@ let
   let
     atLeast = lib.versionAtLeast version;
     icuEnabled = atLeast "10";
-
-  in stdenv.mkDerivation rec {
+    libcxxIncDir = "${llvmPackages_10.libcxx.dev}/include/c++/v1";
+    libcxxLibDir = "${llvmPackages_10.libcxx.out}/lib";
+    clangCxxFlags = "-nostdinc++ -isystem ${libcxxIncDir}";
+    clangCxxLdflags = "-nostdlib++ -L ${libcxxIncDir} -Wl,-rpath,${libcxxLibDir} -lc++ -lc++abi";
+    icuFixed = if !stdenv.hostPlatform.isStatic then icu else
+    (icu.override { stdenv = llvmPackages_10.stdenv; })
+    .overrideAttrs (old: {
+      preConfigure = ''
+        export CC=${llvmPackages_10.stdenv.cc.targetPrefix}cc
+        export CXX=${llvmPackages_10.stdenv.cc.targetPrefix}c++
+        export CXXFLAGS="${clangCxxFlags}"
+        export LDFLAGS="${clangCxxLdflags}"
+      '';
+      buildInputs = (old.buildInputs or []) ++ (with llvmPackages_10; [
+        libcxx
+        libcxxabi
+      ]);
+      NIX_LDFLAGS = " -lc++ -lc++abi";
+    });
+  in stdenv.mkDerivation (rec {
     pname = "postgresql";
     inherit version;
 
@@ -40,7 +59,7 @@ let
 
     buildInputs =
       [ zlib readline openssl libxml2 ]
-      ++ lib.optionals icuEnabled [ icu ]
+      ++ lib.optionals icuEnabled [ icuFixed ]
       ++ lib.optionals enableSystemd [ systemd ]
       ++ lib.optionals gssSupport [ libkrb5 ]
       ++ lib.optionals (!stdenv.isDarwin) [ libossp_uuid ];
@@ -164,7 +183,22 @@ let
       knownVulnerabilities = optional (!atLeast "9.4")
         "PostgreSQL versions older than 9.4 are not maintained anymore!";
     };
-  };
+  } // lib.optionalAttrs stdenv.hostPlatform.isStatic {
+    NIX_LDFLAGS = " -lc++ -lc++abi -lz";
+    postPatch = ''
+      makefiles=$(grep -Rl 'all: all-shared-lib')
+      for file in $makefiles; do
+        sed -i 's/all: all-shared-lib/all: /g' $file
+      done
+      sed -i '/all-lib: all-shared-lib/a all-lib: lib$(NAME).pc' src/Makefile.shlib
+      sed -i 's/all-lib: all-shared-lib/all-lib: all-static-lib/g' src/Makefile.shlib
+      rm -rf contrib
+      rm -rf src/test
+      sed -i '/test\/.*/d' src/Makefile
+      sed -i 's!makefiles \\!makefiles !g' src/Makefile
+      sed -i 's!world-contrib-recurse:!disabled:!g' GNUmakefile.in
+    '';
+  });
 
   postgresqlWithPackages = { postgresql, makeWrapper, buildEnv }: pkgs: f: buildEnv {
     name = "postgresql-and-plugins-${postgresql.version}";
```
libplpgsql.a seems to build successfully but the build fails without any error messages.
