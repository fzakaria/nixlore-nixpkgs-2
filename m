From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 18:26:15 +0000
Message-ID: <100085.c706591552@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706591552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build and run correctly:

```patch
diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
index 21c0194cb04..bdad89e1e52 100644
--- a/pkgs/development/compilers/miranda/default.nix
+++ b/pkgs/development/compilers/miranda/default.nix
@@ -1,37 +1,69 @@
-{ stdenv, lib, fetchurl, fetchpatch, gcc }:
+{ stdenv, lib, fetchzip, fetchpatch, gcc }:
 
 stdenv.mkDerivation rec {
-  version = "2.066";
   pname = "miranda";
+  version = "2.066";
 
-  src = fetchurl {
+  # The build generates object files (`.x`) from module files (`.m`).
+  # To be able to invalidate object file, it contains the `mtime`
+  # of the corresponding module file at the time of the build.
+  # When a file is installed to Nix store its `mtime` is set to `1`,
+  # so the `mtime` field in the object file would no longer match
+  # and Miranda would try to regenerate it at the runtime,
+  # even though it is up to date.
+  # Using `fetchzip` will make all the source files have `mtime=1`
+  # from the start so this mismatch cannot occur.
+  src = fetchzip {
     url = "https://www.cs.kent.ac.uk/people/staff/dat/miranda/src/mira-${builtins.replaceStrings [ "." ] [ "" ] version}-src.tgz";
-    sha256 = "1sqn031agwwgq3pka55pxd6m22dagmkxjhbwrni8gpigihg2h72j";
+    sha256 = "KE/FTL9YW9l7VBAgkFZlqgSM1Bt/BXT6GkkONtyKJjQ=";
   };
 
-  enableParallelBuilding = true;
-
   patches = [
+    # Allow passing `PREFIX` to makeFlags.
+    # Sent upstream on 2020-10-10.
     (fetchpatch {
       name = "fix-makefile-variables.patch";
       url = "https://github.com/jtojnar/miranda/commit/be62d2150725a4c314aa7e3e1e75a165c90be65d.patch";
       sha256 = "0r8nnr7iyzp1a3w3n6y1xi0ralqhm1ifp75yhyj3h1g229vk51a6";
     })
+
+    # Create the installation directories.
+    # Sent upstream on 2020-10-10.
     (fetchpatch {
       name = "add-mkdirs-makefile.patch";
       url = "https://github.com/jtojnar/miranda/commit/048754606625975d5358e946549c41ae7b5d3428.patch";
       sha256 = "1n8xv679i7s789km2dxxrs2pphyyi7vr7rhafqvmkcdmhmxk9h2a";
     })
+
+    # Use correct installation path for finding the library.
+    # Sent upstream on 2020-10-10.
     (fetchpatch {
       name = "c-path-fixes.patch";
       url = "https://github.com/jtojnar/miranda/commit/aea0a118a802a0da6029b781f7cfd388224263cf.patch";
       sha256 = "1z3giv8fzc35a23ga9ahz9d1fbvya67kavnb8h4rv2icbzr5j5gd";
     })
+
+    # Make build reproducible.
+    # Sent upstream on 2020-10-10.
+    (fetchpatch {
+      name = "deterministic-build.patch";
+      url = "https://github.com/jtojnar/miranda/commit/daf8abb8f30ec1cca21698e3fc355578b9f7c571.patch";
+      sha256 = "TC/YrHrMzdlwicJ3oJ/TjwhkufmV3ypemgyqhMmVut4=";
+    })
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gcc ];
+
+  makeFlags = [
+    "CFLAGS=-O2"
+    "PREFIX=${placeholder "out"}"
   ];
 
-  makeFlags = [ "CFLAGS=-O2" "PREFIX=${placeholder "out"}" ];
+  enableParallelBuilding = true;
 
-  buildInputs = lib.optionals stdenv.isDarwin [ gcc ];
+  postPatch = ''
+    patchShebangs quotehostinfo
+  '';
 
   meta = with stdenv.lib; {
     description = "Compiler for Miranda -- a pure, non-strict, polymorphic, higher order functional programming language";
```
