From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixFlakes: enable flakes
Date: Thu, 22 Apr 2021 04:34:13 +0000
Message-ID: <120141.patch.118ef67e0743@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141/commits/118ef67e0743b3b61baab8737e152f31d48b3ddc
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index ac61a64180dc..46f11322484a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -227,6 +227,13 @@ in rec {
     inherit storeDir stateDir confDir boehmgc;
   });
 
-  nixFlakes = nixUnstable;
+  nixFlakes = callPackage ({ makeWrapper, runCommand, ... }:
+    runCommand "nix-flakes" { buildInputs = [ makeWrapper ]; } ''
+      mkdir -p $out/bin
+        for bin in ${nixUnstable}/bin/*; do
+          makeWrapper $bin $out/bin/$(basename $bin) \
+            --suffix NIX_CONFIG "\n" "experimental-features = nix-command flakes"
+        done;
+    '') {};
 
 }
