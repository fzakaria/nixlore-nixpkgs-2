From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wallabag: Drop swiftmailer patch
Date: Wed, 01 Feb 2023 14:18:31 +0000
Message-ID: <213985.patch.a06a1f53cac5@nixpkgs.nixlore.dev>
In-Reply-To: <213985@nixpkgs.nixlore.dev>
References: <213985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213985/commits/a06a1f53cac560be43e05801a5a6ef3dae5973c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The swiftmailer bundle isn't part of the dependencies anymore.

(cherry picked from commit 91391118c7a19c11f9cf2b95f6d0b84dfe04794e)
---
 pkgs/servers/web-apps/wallabag/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index 4fb9c43380da..a9a81119fc1c 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -32,14 +32,6 @@ stdenv.mkDerivation {
 
   patches = [
     ./wallabag-data.patch # exposes $WALLABAG_DATA
-
-    # Use sendmail from php.ini instead of FHS path.
-    (fetchpatch {
-      url = "https://github.com/symfony/swiftmailer-bundle/commit/31a4fed8f621f141ba70cb42ffb8f73184995f4c.patch";
-      stripLen = 1;
-      extraPrefix = "vendor/symfony/swiftmailer-bundle/";
-      sha256 = "rxHiGhKFd/ZWnIfTt6omFLLoNFlyxOYNCHIv/UtxCho=";
-    })
   ];
 
   dontBuild = true;
