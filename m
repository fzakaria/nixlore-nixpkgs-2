From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotify-server: add passthru.tests
Date: Wed, 06 Sep 2023 02:54:16 +0000
Message-ID: <253565.patch.07dc2f027ceb@nixpkgs.nixlore.dev>
In-Reply-To: <253565@nixpkgs.nixlore.dev>
References: <253565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253565/commits/07dc2f027cebc3ccbce45cd7c2c8955392be65cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
index 3df2d833e0ba..6a33f2a40094 100644
--- a/pkgs/servers/gotify/default.nix
+++ b/pkgs/servers/gotify/default.nix
@@ -4,6 +4,7 @@
 , buildGoModule
 , sqlite
 , callPackage
+, nixosTests
 }:
 
 buildGoModule rec {
@@ -39,6 +40,9 @@ buildGoModule rec {
 
   passthru = {
     updateScript = ./update.sh;
+    tests = {
+      nixos = nixosTests.gotify-server;
+    };
   };
 
   # Otherwise, all other subpackages are built as well and from some reason,
