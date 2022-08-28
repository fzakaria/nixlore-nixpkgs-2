From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] sbsigntool: clean up a bit
Date: Sun, 28 Aug 2022 13:31:07 +0000
Message-ID: <188631.patch.3ab75249abcb@nixpkgs.nixlore.dev>
In-Reply-To: <188631@nixpkgs.nixlore.dev>
References: <188631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188631/commits/3ab75249abcbb1b2352999bfb97e2c7bb6f8e5c8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sbsigntool/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/tools/security/sbsigntool/default.nix b/pkgs/tools/security/sbsigntool/default.nix
index 4c548bbd535f..34c5e4d235c8 100644
--- a/pkgs/tools/security/sbsigntool/default.nix
+++ b/pkgs/tools/security/sbsigntool/default.nix
@@ -35,12 +35,7 @@ stdenv.mkDerivation rec {
     automake --add-missing -Wno-portability
 
     ./configure --prefix=$out
-    '';
-
-  installPhase = ''
-    mkdir -p $out
-    make install
-    '';
+  '';
 
   meta = with lib; {
     description = "Tools for maintaining UEFI signature databases";
@@ -50,4 +45,3 @@ stdenv.mkDerivation rec {
     license     = licenses.gpl3;
   };
 }
-
