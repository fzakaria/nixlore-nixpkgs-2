From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] gcc: add nullglob
Date: Mon, 25 Oct 2021 13:44:50 +0000
Message-ID: <142860.patch.5c79af390d07@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/5c79af390d07be848a2eaeb7a97bcad687101dd7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/builder.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 100e0f98dc10..e6f33d12ac63 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -278,13 +278,11 @@ postInstall() {
         done
     fi
 
-    # On darwin include-fixed/root doesn't exist
+    # TODO: On darwin include-fixed/root doesn't exist
     shopt -u failglob
     shopt -s nullglob
     # Get rid of some "fixed" header files
     rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux}
-    shopt -u nullglob
-    shopt -s failglob
 
     # Replace hard links for i686-pc-linux-gnu-gcc etc. with symlinks.
     for i in $out/bin/*-gcc*; do
@@ -293,11 +291,14 @@ postInstall() {
         fi
     done
 
+    # TODO: on musl *-c++* fails to match
     for i in $out/bin/c++ $out/bin/*-c++* $out/bin/*-g++*; do
         if cmp -s $out/bin/g++ $i; then
             ln -sfn g++ $i
         fi
     done
+    shopt -u nullglob
+    shopt -s failglob
 
     # Two identical man pages are shipped (moving and compressing is done later)
     for i in "$out"/share/man/man1/*g++.1; do
