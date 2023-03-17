From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Refactor to only allow darwin
Date: Fri, 17 Mar 2023 21:20:35 +0000
Message-ID: <221724.patch.0a83c2f53a62@nixpkgs.nixlore.dev>
In-Reply-To: <221724@nixpkgs.nixlore.dev>
References: <221724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221724/commits/0a83c2f53a62150f0492139d35ac14a6b1411908
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also removes the throw error check.
---
 pkgs/tools/misc/tmpreaper/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index d6fb7d836f57..8b151b4b4651 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -8,12 +8,6 @@ stdenv.mkDerivation rec {
   pname = "tmpreaper";
   version = "1.6.17";
 
-  preConfigure = ''
-    if ! stdenv.isDarwin then
-      throw "Error: tmpreaper is not supported on non-Darwin platforms"
-    fi
-  '';
-
   buildInputs = [ autoconf automake ];
 
   installPhase = ''
@@ -32,4 +26,5 @@ stdenv.mkDerivation rec {
   homepage = "https://packages.debian.org/sid/tmpreaper";
   description = "Clean up files in directories based on their age";
   license = "GPL-2.0-only";
+  platforms = platforms.darwin;
 }
