From: "Garrit Franke" <32395585+garritfra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qbe: remove unstable artifacts
Date: Sun, 26 Jun 2022 18:09:49 +0000
Message-ID: <179231.patch.886c3e2ba03d@nixpkgs.nixlore.dev>
In-Reply-To: <179231@nixpkgs.nixlore.dev>
References: <179231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179231/commits/886c3e2ba03daf2398b103535eee518dfe2fa8b3
X-GitHub-Login: garritfra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/qbe/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
index a67dec59a2bc..56b2f64de678 100644
--- a/pkgs/development/compilers/qbe/default.nix
+++ b/pkgs/development/compilers/qbe/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
-, fetchgit
-, unstableGitUpdater
+, fetchurl
 , callPackage
 }:
 
@@ -17,10 +16,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  passthru = {
-    tests.can-run-hello-world = callPackage ./test-can-run-hello-world.nix {};
-    updateScript = unstableGitUpdater { };
-  };
+  passthru.tests.can-run-hello-world = callPackage ./test-can-run-hello-world.nix {};
 
   meta = with lib; {
     homepage = "https://c9x.me/compile/";
