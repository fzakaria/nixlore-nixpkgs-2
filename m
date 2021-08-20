From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 20 Aug 2021 19:27:17 +0000
Message-ID: <134992.patch.4958c8e98b71@nixpkgs.nixlore.dev>
In-Reply-To: <134992@nixpkgs.nixlore.dev>
References: <134992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134992/commits/4958c8e98b71b6aaeaddafa5808f49b12f67c90f
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/firestarter/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index c264dd56a8ce..b2ca9a0cab62 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -75,11 +75,9 @@ stdenv.mkDerivation rec {
     "-DFIRESTARTER_BUILD_TYPE=FIRESTARTER_CUDA"
   ];
 
-  enableParalellBuilding = true;
-
   installPhase = ''
     mkdir -p $out/bin
-    cp src/FIRESTARTER${lib.optionalString withCuda ''_CUDA''} $out/bin/
+    cp src/FIRESTARTER${lib.optionalString withCuda "_CUDA"} $out/bin/
   '';
 
   meta = with lib; {
