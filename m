From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] applyPatches: fix adding meta information
Date: Sun, 18 Jun 2023 12:15:17 +0000
Message-ID: <238407.patch.850af444356b@nixpkgs.nixlore.dev>
In-Reply-To: <238407@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407/commits/850af444356b0865337f204c3802b3ac57491695
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 0b6bc4b61296..3d2a5512c58e 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -914,7 +914,7 @@ rec {
       installPhase = "cp -R ./ $out";
     }
     # Carry `meta` information from the underlying `src` if present.
-    // (optionalAttrs (builtins.hasAttr "meta" src) src.meta)
+    // (optionalAttrs (src?meta) { inherit (src) meta; })
     // (removeAttrs args [ "src" "name" "patches" "postPatch" ]);
 
   /* An immutable file in the store with a length of 0 bytes. */
