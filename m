From: "Denis Bueno" <dbueno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cflow: include darwin
Date: Sat, 09 Jan 2021 17:40:15 +0000
Message-ID: <108875.patch.d5eb22ffe377@nixpkgs.nixlore.dev>
In-Reply-To: <108875@nixpkgs.nixlore.dev>
References: <108875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108875/commits/d5eb22ffe3772f6c30f0347e359b5fd1028c1cfc
X-GitHub-Login: dbueno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cflow no longer errors out on darwin
---
 pkgs/development/tools/misc/cflow/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/cflow/default.nix b/pkgs/development/tools/misc/cflow/default.nix
index 1215c29c4776..8c271bd76732 100644
--- a/pkgs/development/tools/misc/cflow/default.nix
+++ b/pkgs/development/tools/misc/cflow/default.nix
@@ -45,13 +45,6 @@ stdenv.mkDerivation rec {
 
     maintainers = [ maintainers.vrthra ];
 
-    /* On Darwin, build fails with:
-
-       Undefined symbols:
-         "_argp_program_version", referenced from:
-             _argp_program_version$non_lazy_ptr in libcflow.a(argp-parse.o)
-       ld: symbol(s) not found
-     */
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
