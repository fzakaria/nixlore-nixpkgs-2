From: "Further" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rrsync: change per script to python script
Date: Sat, 05 Nov 2022 18:58:35 +0000
Message-ID: <199743.patch.349cf2ea3ac5@nixpkgs.nixlore.dev>
In-Reply-To: <199743@nixpkgs.nixlore.dev>
References: <199743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199743/commits/349cf2ea3ac535c50f4817644303465a13012627
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a91cea12b15e4941570928533a21e64293e9d8b6)
---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index a85df8fa4682..8a8e5d4cee74 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -1,10 +1,10 @@
-{ lib, stdenv, fetchurl, perl, rsync, fetchpatch }:
+{ lib, stdenv, fetchurl, python, rsync, fetchpatch }:
 
 stdenv.mkDerivation {
   pname = "rrsync";
   inherit (rsync) version src;
 
-  buildInputs = [ rsync perl ];
+  buildInputs = [ rsync python ];
 
   # Skip configure and build phases.
   # We just want something from the support directory
