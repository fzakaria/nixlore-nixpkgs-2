From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writeTextFile: Support destinations with spaces
Date: Mon, 15 Nov 2021 10:55:40 +0000
Message-ID: <146118.patch.5c3c80e21ca3@nixpkgs.nixlore.dev>
In-Reply-To: <146118@nixpkgs.nixlore.dev>
References: <146118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146118/commits/5c3c80e21ca3edb42157dd9539b08fbe5cf1c72b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 3c9f3189d2cf..c055707a90e1 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -121,7 +121,7 @@ rec {
         allowSubstitutes = false;
       }
       ''
-        n=$out${destination}
+        n="$out${destination}"
         mkdir -p "$(dirname "$n")"
 
         if [ -e "$textPath" ]; then
