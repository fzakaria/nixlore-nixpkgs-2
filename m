From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] Update default.nix
Date: Wed, 18 May 2022 03:20:37 +0000
Message-ID: <173452.patch.751361d27911@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/751361d2791193aa41fd0944989ae20bd1bb9ee6
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 099d7058e680..ecf8784dff01 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -67,12 +67,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    simple = runCommand "${pname}-test" {} ''
-      [ $(${nbb}/bin/nbb -e '(+ 1 2)') = '3' ]
-      touch $out
-    '';
-  };
+  doInstallCheck = true;
+  
+  installCheckPhase = ''
+    [ $($out/bin/nbb -e '(+ 1 2)') = '3' ]
+  '';
 
   enableParallelBuilding = true;
 
