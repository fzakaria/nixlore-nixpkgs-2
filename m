From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Make rustc work. experimentally disable allow-shlib-undefined
Date: Tue, 12 Sep 2023 18:29:36 +0000
Message-ID: <254801.patch.a1e5321aa36f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/a1e5321aa36f24238cced6ebeff31bc6063c3857
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix       | 11 ++++++-----
 pkgs/development/compilers/llvm/16/libcxx/default.nix |  3 +++
 pkgs/development/compilers/rust/cargo.nix             |  6 +++++-
 pkgs/development/compilers/rust/rustc.nix             |  5 ++---
 pkgs/stdenv/freebsd/default.nix                       |  3 ---
 5 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 68cf01e7c4bb..80f1ad7aa716 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -330,11 +330,12 @@ stdenv.mkDerivation {
       echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/libc-ldflags
     ''
 
-    + optionalString stdenv.targetPlatform.isFreeBSD ''
-      echo "-rpath ${libc_lib}/lib" >> $out/nix-support/libc-ldflags
-      # TODO is this the right place to put this flag?
-      echo "--allow-shlib-undefined" >> $out/nix-support/libc-ldflags
-    ''
+    # TODO(@rhelmot) is this actually necessary?
+    #+ optionalString (stdenv.targetPlatform.isFreeBSD) ''
+    #  echo "-rpath ${libc_lib}/lib" >> $out/nix-support/libc-ldflags
+    #  # TODO is this the right place to put this flag?
+    #  echo "--allow-shlib-undefined" >> $out/nix-support/libc-ldflags
+    #''
 
     ##
     ## GNU specific extra strip flags
diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 1c10d475d878..490e881ad3bd 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -99,8 +99,11 @@ stdenv.mkDerivation rec {
   ninjaFlags = lib.optional headersOnly "generate-cxx-headers";
   installTargets = lib.optional headersOnly "install-cxx-headers";
 
+  # (at least) on freebsd, libc++.so is a linker script that includes -lc++abi.
+  # ld-wrapper can't detect this and add the c++abi rpath, so we link it in.
   postInstall = lib.optionalString (!headersOnly && cxxabi.libName == "c++abi") ''
     ln -s ${lib.getLib cxxabi}/lib/libc++abi.so $out/lib/libc++abi.so
+    ln -s ${lib.getLib cxxabi}/lib/libc++abi.so.1 $out/lib/libc++abi.so.1
   '';
 
   passthru = {
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 1bc1777acd47..93ca52ad1700 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -2,6 +2,7 @@
 , file, curl, pkg-config, python3, openssl, cmake, zlib
 , installShellFiles, makeWrapper, rustPlatform, rustc
 , CoreFoundation, Security
+, freebsd
 , auditable ? !cargo-auditable.meta.broken
 , cargo-auditable
 , pkgsBuildBuild
@@ -69,7 +70,10 @@ rustPlatform.buildRustPackage.override {
     zlib
   ];
   buildInputs = [ file curl python3 openssl zlib ]
-    ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
+    ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ]
+    # TODO(@rhelmot) should these be made propagated build inputs? what about libcxx?
+    ++ lib.optionals stdenv.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat ])
+  ;
 
   # cargo uses git-rs which is made for a version of libgit2 from recent master that
   # is not compatible with the current version in nixpkgs.
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index ec8655fda7db..1655fb493483 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -5,9 +5,8 @@
 , pkg-config, openssl, xz
 , libiconv
 , which, libffi
-, freebsd
 , libcxx
-, libcxxabi
+, freebsd
 , withBundledLLVM ? false
 , enableRustcDev ? true
 , version
@@ -240,7 +239,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ openssl ]
     ++ optionals stdenv.isDarwin [ libiconv Security ]
-    ++ optionals stdenv.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat ])
+    ++ optionals stdenv.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat libcxx ])
     ++ optional (!withBundledLLVM) llvmShared;
 
   outputs = [ "out" "man" "doc" ];
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 7dfe72ac3e66..94c59f293cb4 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -311,9 +311,6 @@ in
         inherit (prevStage) fetchurl;
         libcxxabi = self.llvmPackages_16.libcxxabi;
         libcxx = self.llvmPackages_16.libcxx;
-        #libcxxrt = self.callPackage ../../development/libraries/libcxxrt {
-        #  stdenv = prevStage.
-        #};
         clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
         freebsd = super.freebsd.overrideScope (self: super: {
           stdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
