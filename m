From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] etlegacy: build server and client
Date: Sat, 19 Aug 2023 20:37:00 +0000
Message-ID: <250249.patch.f07f9addb14c@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/f07f9addb14c7c4dac2563faa4f74575e8514fde
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index 28eb6a7602a8..14b711947f10 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -95,7 +95,7 @@ in
     cmakeFlags = [
       "-DCMAKE_BUILD_TYPE=Release"
       "-DCROSS_COMPILE32=0"
-      "-DBUILD_SERVER=0"
+      "-DBUILD_SERVER=1"
       "-DBUILD_CLIENT=1"
       "-DBUNDLED_JPEG=0"
       "-DBUNDLED_LIBS=0"
@@ -116,6 +116,7 @@ in
       ln -s ${pak1} $ETMAIN/pak1.pk3
       ln -s ${pak2} $ETMAIN/pak2.pk3
       makeWrapper $out/${mainProgram} $out/bin/${mainProgram} --chdir $out
+      makeWrapper $out/etlded.* $out/bin/etlded --chdir $out
     '';
 
     meta = with lib; {
