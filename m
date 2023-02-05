From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "wallabag: Drop swiftmailer patch"
Date: Sun, 05 Feb 2023 17:06:19 +0000
Message-ID: <214788.patch.acf6920c8182@nixpkgs.nixlore.dev>
In-Reply-To: <214788@nixpkgs.nixlore.dev>
References: <214788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214788/commits/acf6920c8182fc4ae82734b8e8d7ef5bafe89c47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is still needed in 2.5.3.
It was removed because it did not apply to previous tarball,
which was accidentally generated from wrong branch.
It applies again after 2692bb8570e09a255a2e81a6f2f911df9d6b9ef4.

This reverts commit 91391118c7a19c11f9cf2b95f6d0b84dfe04794e.

(cherry picked from commit a4764363a2d256669c2fce2c9a202eba66d6a387)
---
 pkgs/servers/web-apps/wallabag/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index fda8dda9891a..956f33ca7404 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -32,6 +32,14 @@ stdenv.mkDerivation {
 
   patches = [
     ./wallabag-data.patch # exposes $WALLABAG_DATA
+
+    # Use sendmail from php.ini instead of FHS path.
+    (fetchpatch {
+      url = "https://github.com/symfony/swiftmailer-bundle/commit/31a4fed8f621f141ba70cb42ffb8f73184995f4c.patch";
+      stripLen = 1;
+      extraPrefix = "vendor/symfony/swiftmailer-bundle/";
+      sha256 = "rxHiGhKFd/ZWnIfTt6omFLLoNFlyxOYNCHIv/UtxCho=";
+    })
   ];
 
   dontBuild = true;
