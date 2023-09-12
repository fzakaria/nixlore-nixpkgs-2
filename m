From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] remove TODOs
Date: Tue, 12 Sep 2023 18:29:48 +0000
Message-ID: <254801.patch.9d00d9a6094f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/9d00d9a6094fc02dc4078f8bcd681473eaccfc8f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix   | 7 -------
 pkgs/development/compilers/gcc/common/builder.nix | 2 +-
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 80f1ad7aa716..7ded134ac5ca 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -330,13 +330,6 @@ stdenv.mkDerivation {
       echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/libc-ldflags
     ''
 
-    # TODO(@rhelmot) is this actually necessary?
-    #+ optionalString (stdenv.targetPlatform.isFreeBSD) ''
-    #  echo "-rpath ${libc_lib}/lib" >> $out/nix-support/libc-ldflags
-    #  # TODO is this the right place to put this flag?
-    #  echo "--allow-shlib-undefined" >> $out/nix-support/libc-ldflags
-    #''
-
     ##
     ## GNU specific extra strip flags
     ##
diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 49949b1c24e6..f434d2cb40d8 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -290,7 +290,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
   # HACK: this is an extremely scorched-earth solution to a very strange problem
   # references to the previous gcc seem to be retained in ALL shared objects
   # not sure why this rpath is being included
-  + lib.optionalString (stdenv.isFreeBSD && /* TODO(@rhelmot) */ (stdenv.name == "stdenv-freebsd" || stdenv.name == "stdenv-freebsd-boot-1")) ''
+  + lib.optionalString (stdenv.isFreeBSD) ''
     PARENT_CC_HASH="$(echo "${lib.getLib stdenv.cc.cc}" | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
     sed -i -e "s|$PARENT_CC_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
   '';
