From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Use $ORIGIN in rpath
Date: Wed, 05 Jan 2022 03:23:37 +0000
Message-ID: <153542.patch.2ceec4db4c2a@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/2ceec4db4c2a769ba89e26c3a9347d7b846c1a97
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index da81b571fea7..6fc1c6dbcb96 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -208,7 +208,7 @@ stdenv.mkDerivation rec {
     ${lib.optionalString (lib.versionAtLeast version "11") ''
       while IFS= read -r -d $'\0' i; do
         echo "patching $i..."
-        patchelf --set-rpath "$rpath:$out/target-linux-x64" $i
+        patchelf --set-rpath "$rpath:\$ORIGIN" $i
       done < <(find $out/target-linux-x64 -type f -name '*.so' -print0)
     ''}
   '';
