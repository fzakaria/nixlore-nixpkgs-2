From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gcc: move two comments from bash code to Nix code
Date: Fri, 16 Jun 2023 09:34:18 +0000
Message-ID: <238069.patch.6340043e0d7c@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/6340043e0d7c4cea93bb83d250565253301e50e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e1ac36b2b3fb..59ce51061fe4 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -179,9 +179,9 @@ in {
     configureScript=../$sourceRoot/configure
   '';
 
+  # Avoid store paths when embedding ./configure flags into gcc.
+  # Mangled arguments are still useful when reporting bugs upstream.
   postConfigure = ''
-    # Avoid store paths when embedding ./configure flags into gcc.
-    # Mangled arguments are still useful when reporting bugs upstream.
     sed -e "/TOPLEVEL_CONFIGURE_ARGUMENTS=/ s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i Makefile
   '';
 
@@ -206,8 +206,8 @@ in {
     ln -s lib "${builtins.placeholder "lib"}/${ifNullThen targetConfig ""}/lib32"
   '';
 
+  # Move runtime libraries to lib output.
   postInstall = ''
-    # Move runtime libraries to lib output.
     moveToOutput "${targetConfigSlash}lib/lib*.so*" "${builtins.placeholder "lib"}"
     moveToOutput "${targetConfigSlash}lib/lib*.la"  "${builtins.placeholder "lib"}"
     moveToOutput "${targetConfigSlash}lib/lib*.dylib" "${builtins.placeholder "lib"}"
