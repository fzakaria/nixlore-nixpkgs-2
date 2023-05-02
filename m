From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodejs: explicitly disable __contentAddressed"
Date: Tue, 02 May 2023 20:12:53 +0000
Message-ID: <229538.patch.4d7e3a04c18a@nixpkgs.nixlore.dev>
In-Reply-To: <229538@nixpkgs.nixlore.dev>
References: <229538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229538/commits/4d7e3a04c18aaee7725c67d7bec053f228a79be8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 52283d89bddf..18edea1ab65b 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -96,14 +96,6 @@ let
 
     enableParallelBuilding = true;
 
-    # Don't allow enabling content addressed conversion as `nodejs`
-    # checksums it's image before conversion happens and image loading
-    # breaks:
-    #   $ nix build -f. nodejs --arg config '{ contentAddressedByDefault = true; }'
-    #   $ ./result/bin/node
-    #   Check failed: VerifyChecksum(blob).
-    __contentAddressed = false;
-
     passthru.interpreterName = "nodejs";
 
     passthru.pkgs = callPackage ../../node-packages/default.nix {
