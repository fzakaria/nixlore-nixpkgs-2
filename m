From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gcc: add `-g` to `declare`
Date: Thu, 15 Jun 2023 03:07:46 +0000
Message-ID: <237856.patch.5eaf17927e28@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856/commits/5eaf17927e285e207d66fcf497707a8af22ac0b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash `declare` builtin works differently when it occurs inside
function, as it now does due to breaking up the monolithic
`builder.sh` into separate phases.  We have to add `-g` in order to
get the outside-of-a-bash-function behavior when using `declare`
within a bash function.
---
 pkgs/development/compilers/gcc/common/builder.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 0e3f0bdad61c..72a06383c92b 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -24,7 +24,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
 
     if test "$noSysDirs" = "1"; then
 
-        declare \
+        declare -g \
             EXTRA_FLAGS_FOR_BUILD EXTRA_FLAGS EXTRA_FLAGS_FOR_TARGET \
             EXTRA_LDFLAGS_FOR_BUILD EXTRA_LDFLAGS_FOR_TARGET
 
@@ -51,7 +51,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
             extraLDFlags=("-L$libc_libdir" "-rpath" "$libc_libdir"
                           "''${extraLDFlags[@]}")
             for i in "''${extraLDFlags[@]}"; do
-                declare EXTRA_LDFLAGS''${post}+=" -Wl,$i"
+                declare -g EXTRA_LDFLAGS''${post}+=" -Wl,$i"
             done
         done
 
@@ -72,11 +72,11 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
                 # Use *real* header files, otherwise a limits.h is generated that
                 # does not include Libc's limits.h (notably missing SSIZE_MAX,
                 # which breaks the build).
-                declare NIX_FIXINC_DUMMY''${post}="$libc_devdir/include"
+                declare -g NIX_FIXINC_DUMMY''${post}="$libc_devdir/include"
             else
                 # Hack: support impure environments.
                 extraFlags=("-isystem" "/usr/include")
-                declare NIX_FIXINC_DUMMY''${post}=/usr/include
+                declare -g NIX_FIXINC_DUMMY''${post}=/usr/include
             fi
 
             extraFlags=("-I''${!curFIXINC}" "''${extraFlags[@]}")
@@ -92,7 +92,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
                 extraFlags=("-O2" "''${extraFlags[@]}")
             fi
 
-            declare EXTRA_FLAGS''${post}="''${extraFlags[*]}"
+            declare -g EXTRA_FLAGS''${post}="''${extraFlags[*]}"
         done
 
         if test -z "''${targetConfig-}"; then
