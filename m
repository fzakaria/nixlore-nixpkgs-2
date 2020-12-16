From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "release: disable darwin bootstrapped stdenv test"
Date: Wed, 16 Dec 2020 09:15:55 +0000
Message-ID: <107013.patch.84daff4b8482@nixpkgs.nixlore.dev>
In-Reply-To: <107013@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013/commits/84daff4b8482c3ed5703df995b61d3223240f293
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrap tools are now aligned.

This reverts commit c5b0f56ae4e4ff22ecb56676bc583c6e750a5688.
---
 pkgs/top-level/release.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index cacc77fea30d..5fc6e91b3118 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -173,13 +173,8 @@ let
             in {
               # Lightweight distribution and test
               inherit (bootstrap) dist test;
-
               # Test a full stdenv bootstrap from the bootstrap tools definition
-              # Temporarily disabled. The darwin bootstrap is transitioning the
-              # structure of bootstrap tools. The tools that are generated as
-              # part of the current package set cannot be unpacked in the same
-              # way as the tools used by the current package set.
-              # inherit (bootstrap.test-pkgs) stdenv;
+              inherit (bootstrap.test-pkgs) stdenv;
             };
           };
 
