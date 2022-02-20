From: "Robert Scott" <github@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lib.sourceTypes: simplify implementation
Date: Sun, 20 Feb 2022 19:30:50 +0000
Message-ID: <161098.patch.d4c902319f23@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098/commits/d4c902319f231f9df4c3746f8ab41cb2ab4a732e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Foremny <aforemny@posteo.de>
---
 lib/source-types.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/lib/source-types.nix b/lib/source-types.nix
index 8a4ab540b9da..c4f263dcf464 100644
--- a/lib/source-types.nix
+++ b/lib/source-types.nix
@@ -1,17 +1,11 @@
 { lib }:
 
-lib.mapAttrs (tname: tset: let
-  defaultSourceType = {
+let
+  defaultSourceType = tname: {
     shortName = tname;
     isSource = false;
   };
-
-  mkSourceType = sourceTypeDeclaration: let
-    applyDefaults = sourceType: defaultSourceType // sourceType;
-  in lib.pipe sourceTypeDeclaration [
-    applyDefaults
-  ];
-in mkSourceType tset) {
+in lib.mapAttrs (tname: tset: defaultSourceType tname // tset) {
 
   fromSource = {
     isSource = true;
