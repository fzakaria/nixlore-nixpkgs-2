From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bqn386: split woff2 fonts into a separate output
Date: Fri, 07 Apr 2023 02:08:34 +0000
Message-ID: <225087.patch.8f78917c09ab@nixpkgs.nixlore.dev>
In-Reply-To: <225087@nixpkgs.nixlore.dev>
References: <225087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225087/commits/8f78917c09ab43f496e2d4e2d10c086594922b11
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/bqn386/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/bqn386/default.nix b/pkgs/data/fonts/bqn386/default.nix
index b908e2e2381e..de1be0cc6f55 100644
--- a/pkgs/data/fonts/bqn386/default.nix
+++ b/pkgs/data/fonts/bqn386/default.nix
@@ -11,20 +11,22 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-f0MbrxdkEiOqod41U07BvdDFDbFCqJuGyDIcx2Y24D0=";
   };
 
+  outputs = [ "out" "woff2" ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 -t $out/share/fonts/truetype *.ttf
-    install -Dm644 -t $out/share/fonts/woff2 *.woff2
+    install -Dm444 -t $out/share/fonts/truetype *.ttf
+    install -Dm444 -t $woff2/share/fonts/woff2 *.woff2
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "An APL and BQN font extending on APL386";
     homepage = "https://dzaima.github.io/BQN386/";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ skykanin ];
-    platforms = platforms.all;
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ skykanin ];
+    platforms = lib.platforms.all;
   };
 }
