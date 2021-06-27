From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] imapsync: use "makeFlags" instead of patching "Makefile"
Date: Sun, 27 Jun 2021 21:29:18 +0000
Message-ID: <128462.patch.3047ef4cc73c@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/3047ef4cc73cb16c9a5c92bf1442766918b2b1c1
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/imapsync/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index 85b19dfd8217..56c772d693ff 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -10,9 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0ckd968aimrxr6w7p6y67xspjbc9yijv7s7pc2yaricxxg26pg3q";
   };
 
-  patchPhase = ''
-    sed -i -e s@/usr@$out@ Makefile
-  '';
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postInstall = ''
     wrapProgram $out/bin/imapsync --set PERL5LIB $PERL5LIB
