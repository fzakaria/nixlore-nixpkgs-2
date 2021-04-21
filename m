From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 21 Apr 2021 17:04:17 +0000
Message-ID: <120089.patch.2e5817e0a293@nixpkgs.nixlore.dev>
In-Reply-To: <120089@nixpkgs.nixlore.dev>
References: <120089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120089/commits/2e5817e0a293185a4fe52d89f6f6c828210a01e7
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/tools/esbuild/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
index d9a76e5d9fcb..e23894c42a0a 100644
--- a/pkgs/development/tools/esbuild/default.nix
+++ b/pkgs/development/tools/esbuild/default.nix
@@ -1,12 +1,9 @@
 { buildGoModule, fetchFromGitHub, lib }:
 
-let
+buildGoModule rec {
   pname = "esbuild";
   version = "0.11.12";
 
-in buildGoModule {
-  inherit pname version;
-
   src = fetchFromGitHub {
     owner = "evanw";
     repo = "esbuild";
@@ -21,6 +18,5 @@ in buildGoModule {
     homepage = "https://esbuild.github.io";
     license = licenses.mit;
     maintainers = with maintainers; [ lucus16 ];
-    platforms = platforms.all;
   };
 }
