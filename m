From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Replace while-read-find with for loop
Date: Wed, 05 Jan 2022 03:23:39 +0000
Message-ID: <153542.patch.006d20e922b8@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/006d20e922b832d78336fd25288b52ed5a24d56a
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index ae394891b162..4680e504cd96 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -206,10 +206,10 @@ stdenv.mkDerivation rec {
       fi
     done < <(find $out $lib $doc -type f -print0)
   '' + lib.optionalString (lib.versionAtLeast version "11") ''
-    while IFS= read -r -d $'\0' i; do
-      echo "patching $i..."
-      patchelf --set-rpath "$rpath:\$ORIGIN" $i
-    done < <(find $out/target-linux-x64 -type f -name '*.so' -print0)
+    for file in $out/target-linux-x64/*.so; do
+      echo "patching $file..."
+      patchelf --set-rpath "$rpath:\$ORIGIN" $file
+    done
   '';
 
   # Set RPATH so that libcuda and other libraries in
