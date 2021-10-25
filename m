From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] gcc: remove failglob
Date: Mon, 25 Oct 2021 13:44:48 +0000
Message-ID: <142860.patch.a5a846c53a01@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/a5a846c53a010e5228b3420898817bd7b0aeabf8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/builder.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 5dc375bd8d54..100e0f98dc10 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -222,6 +222,9 @@ postInstall() {
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dll.a" "${!outputLib}"
     moveToOutput "share/gcc-*/python" "${!outputLib}"
 
+    # on musl *.la doesn't match anything
+    shopt -u failglob
+    shopt -s nullglob
     for i in "${!outputLib}/${targetConfig}"/lib/*.{la,py}; do
         substituteInPlace "$i" --replace "$out" "${!outputLib}"
     done
@@ -235,6 +238,8 @@ postInstall() {
             substituteInPlace "$i" --replace "$out" "${!outputLib}"
         done
     fi
+    shopt -u nullglob
+    shopt -s failglob
 
     # Remove `fixincl' to prevent a retained dependency on the
     # previous gcc.
