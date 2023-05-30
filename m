From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tecoc: unstable-2020-11-03 -> unstable-2023-04-21
Date: Tue, 30 May 2023 02:59:14 +0000
Message-ID: <234917.patch.74c2a065a298@nixpkgs.nixlore.dev>
In-Reply-To: <234917@nixpkgs.nixlore.dev>
References: <234917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234917/commits/74c2a065a298c3814ed7ca2d33ce26694eef3a96
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, an experimental updater
---
 pkgs/applications/editors/tecoc/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
index df0ddf34d201..94889a13ef6d 100644
--- a/pkgs/applications/editors/tecoc/default.nix
+++ b/pkgs/applications/editors/tecoc/default.nix
@@ -2,17 +2,18 @@
 , lib
 , fetchFromGitHub
 , ncurses
+, unstableGitUpdater
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tecoc";
-  version = "unstable-2020-11-03";
+  version = "unstable-2023-04-21";
 
   src = fetchFromGitHub {
     owner = "blakemcbride";
     repo = "TECOC";
-    rev = "79fcb6cfd6c5f9759f6ec46aeaf86d5806b13a0b";
-    hash = "sha256-JooLvoh9CxLHLOXXxE7zA7R9yglr9BGUwX4nrw2/vIw=";
+    rev = "021d1d15242b9d6c84d70c9ffcf1871793898f0a";
+    hash = "sha256-VGIO+uiAZkdzLYmJztmnKTS4HDIVow4AimaneHj7E1M=";
   };
 
   buildInputs = [ ncurses ];
@@ -49,6 +50,10 @@ stdenv.mkDerivation {
     popd
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    url = finalAttrs.meta.homepage;
+  };
+
   meta = {
     homepage = "https://github.com/blakemcbride/TECOC";
     description = "A clone of the good old TECO editor";
@@ -72,4 +77,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.AndersonTorres ];
     platforms = lib.platforms.unix;
   };
-}
+})
