From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: pass hostEqualsTarget to builder
Date: Tue, 10 Jan 2023 20:37:10 +0000
Message-ID: <210097.patch.f83eb9c86bc8@nixpkgs.nixlore.dev>
In-Reply-To: <210097@nixpkgs.nixlore.dev>
References: <210097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210097/commits/f83eb9c86bc817e5b1fd9e7bda537c38a4f81556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently gcc's builder.sh (ab)uses `targetConfig` to determine if
host==target.  For external bootstrap we may need to pass a
`targetConfig` even for native builds.  Therefore this commit passes
a separate flag to indicate if host==target.
---
 pkgs/development/compilers/gcc/10/default.nix                | 1 +
 pkgs/development/compilers/gcc/11/default.nix                | 1 +
 pkgs/development/compilers/gcc/12/default.nix                | 1 +
 pkgs/development/compilers/gcc/4.8/default.nix               | 1 +
 pkgs/development/compilers/gcc/4.9/default.nix               | 1 +
 pkgs/development/compilers/gcc/6/default.nix                 | 1 +
 pkgs/development/compilers/gcc/7/default.nix                 | 1 +
 pkgs/development/compilers/gcc/8/default.nix                 | 1 +
 pkgs/development/compilers/gcc/9/default.nix                 | 1 +
 pkgs/development/compilers/gcc/builder.sh                    | 4 ++--
 pkgs/development/compilers/gcc/common/extra-target-flags.nix | 2 ++
 11 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index e4cebab266e8..ae5e64dc98fa 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -257,6 +257,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index de764b9ccc7c..e42ad6c4e5b5 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -261,6 +261,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index 3c9362fee1ad..7486c6e5ddd2 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -299,6 +299,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index ba084af53ee5..d376eed8f46b 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -277,6 +277,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index c28ef88ce933..4c6e158e2b17 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -297,6 +297,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index 8bd9d41f1eae..880967e71cd4 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -308,6 +308,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 637be9fd971c..c4ed5e6dd929 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -263,6 +263,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 4eb47d00c5c2..669a2404a837 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -241,6 +241,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 4c49cdaa3e25..80d64b6a4bd3 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -256,6 +256,7 @@ stdenv.mkDerivation ({
     })
     EXTRA_FLAGS_FOR_TARGET
     EXTRA_LDFLAGS_FOR_TARGET
+    hostEqualsTarget
     ;
 
   passthru = {
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 2d7a058fa015..dc0f89ef404f 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -96,7 +96,7 @@ if test "$noSysDirs" = "1"; then
         declare EXTRA_FLAGS${post}="${extraFlags[*]}"
     done
 
-    if test -z "${targetConfig-}"; then
+    if test "$hostEqualsTarget" == 1; then
         # host = target, so the flags are the same
         EXTRA_FLAGS_FOR_TARGET="$EXTRA_FLAGS"
         EXTRA_LDFLAGS_FOR_TARGET="$EXTRA_LDFLAGS"
@@ -128,7 +128,7 @@ if test "$noSysDirs" = "1"; then
         "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
     )
 
-    if test -z "${targetConfig-}"; then
+    if test "$hostEqualsTarget" == 1; then
         makeFlagsArray+=(
             "BOOT_CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
             "BOOT_LDFLAGS=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index 4dedd333b002..2550c48af36c 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -5,6 +5,8 @@ let
 in
 
 {
+  hostEqualsTarget = stdenv.hostPlatform == stdenv.targetPlatform;
+
   # For non-cross builds these flags are currently assigned in builder.sh.
   # It would be good to consolidate the generation of makeFlags
   # ({C,CXX,LD}FLAGS_FOR_{BUILD,TARGET}, etc...) at some point.
