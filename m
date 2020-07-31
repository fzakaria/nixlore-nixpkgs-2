From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/50] hakuneko: use lib.getLib udev instead of udev.lib
Date: Fri, 31 Jul 2020 16:27:31 +0000
Message-ID: <94354.patch.4c86ad770d6a@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354/commits/4c86ad770d6a389795d3ff17ed3b43afc195f3f7
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will pick the `lib` output if it exists, otherwise default to `out`.
---
 pkgs/tools/misc/hakuneko/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
index 34405ccc7bea..6389d41cdfed 100644
--- a/pkgs/tools/misc/hakuneko/default.nix
+++ b/pkgs/tools/misc/hakuneko/default.nix
@@ -6,6 +6,7 @@
 , makeWrapper
 , udev
 , stdenv
+, lib
 , wrapGAppsHook
 }:
 let
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
   '';
 
   runtimeDependencies = [
-    udev.lib
+    (lib.getLib udev)
   ];
 
   postFixup = ''
