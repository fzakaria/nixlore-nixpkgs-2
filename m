From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] Revert "glib: fix musl build"
Date: Tue, 05 Oct 2021 08:53:13 +0000
Message-ID: <140584.patch.436f960f2ac3@nixpkgs.nixlore.dev>
In-Reply-To: <140584@nixpkgs.nixlore.dev>
References: <140584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140584/commits/436f960f2ac3f27e896c651a01c5c2c10a8557b7
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed with the previous PIE hardening fixes.

This reverts commit 74e0aaaa30c1751450cddf055a5eb4ca64d7e33b.
---
 pkgs/development/libraries/glib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 3c8fe4d569fa..772b913f6748 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -134,8 +134,6 @@ stdenv.mkDerivation rec {
     "-DG_DISABLE_CAST_CHECKS"
   ];
 
-  hardeningDisable = [ "pie" ];
-
   postPatch = ''
     chmod +x gio/tests/gengiotypefuncs.py
     patchShebangs gio/tests/gengiotypefuncs.py
