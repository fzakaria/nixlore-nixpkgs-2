From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Refactor to only allow darwin
Date: Fri, 24 Mar 2023 21:26:21 +0000
Message-ID: <222953.patch.045b6ac52c9a@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/045b6ac52c9a741f1400a9f21e33fd448dab7f73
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
