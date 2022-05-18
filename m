From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] Update default.nix
Date: Wed, 18 May 2022 03:20:17 +0000
Message-ID: <173452.patch.1505cedbe501@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/1505cedbe50121efd36c0f6041cc28e4f1cc883d
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 374f7396a906..35f29bdd58e4 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -65,15 +65,9 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/nbb --help > /dev/null
+    [ $($out/bin/nbb -e '(+ 1 2)') = '3' ]
   '';
 
-  passthru.tests = {
-    simple = runCommand "${pname}-test" {} ''
-      [ $(${nbb}/bin/nbb -e '(+ 1 2)') = '3' ]
-      touch $out
-    '';
-  };
-
   enableParallelBuilding = true;
 
   meta = with lib; {
@@ -83,6 +77,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       PlumpMath
     ];
-    platforms = platforms.all;
+    platforms = platforms.unix;
   };
 }
