From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimpager: minor formatting, don#t overwrite buildPhase, update meta
Date: Tue, 16 Nov 2021 18:13:24 +0000
Message-ID: <146283.patch.a2c11fca59c9@nixpkgs.nixlore.dev>
In-Reply-To: <146283@nixpkgs.nixlore.dev>
References: <146283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146283/commits/a2c11fca59c9209c8082518678c8e4dbbf72d262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vimpager/build.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
index c77f623c5dcd..ace6322b992e 100644
--- a/pkgs/tools/misc/vimpager/build.nix
+++ b/pkgs/tools/misc/vimpager/build.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , coreutils
 , sharutils
@@ -8,15 +9,14 @@
 }:
 
 stdenv.mkDerivation {
-  inherit version;
   pname = "vimpager";
+  inherit version;
 
   src = fetchFromGitHub {
+    owner = "rkitover";
+    repo = "vimpager";
+    rev = version;
     inherit sha256;
-
-    owner  = "rkitover";
-    repo   = "vimpager";
-    rev    = version;
   };
 
   nativeBuildInputs = [ sharutils ]; # for uuencode
@@ -26,16 +26,15 @@ stdenv.mkDerivation {
     "PREFIX=$(out)"
   ];
 
-  buildPhase = ''
+  preBuild = ''
     sed -i 's,/bin/cat,${coreutils}/bin/cat,g' vimpager
-    make
   '';
 
-
   meta = with lib; {
     description = "Use Vim as PAGER";
-    homepage    = "https://www.vim.org/scripts/script.php?script_id=1723";
-    license     = with licenses; [ bsd2 mit vim ];
-    platforms   = platforms.unix;
+    homepage = "https://www.vim.org/scripts/script.php?script_id=1723";
+    license = with licenses; [ bsd2 mit vim ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [];
   };
 }
