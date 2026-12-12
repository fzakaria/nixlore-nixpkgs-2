From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.mkDerivation: support strictDeps and __structuredAttrs
Date: Sat, 12 Dec 2026 21:23:20 +0000
Message-ID: <601539.patch.4ad5617ea4a2@nixpkgs.nixlore.dev>
In-Reply-To: <601539@nixpkgs.nixlore.dev>
References: <601539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601539/commits/4ad5617ea4a2beb5ff6ee42af2283ad82e0eba79
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index c7d680c776af..17f66f99058a 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -90,6 +90,8 @@ in
 {
   pname,
   dontStrip ? stdenv.hostPlatform.isGhcjs,
+  strictDeps ? false,
+  __structuredAttrs ? false,
   version,
   revision ? null,
   sha256 ? null,
@@ -643,7 +645,12 @@ lib.fix (
 
   stdenv.mkDerivation (
     {
-      inherit pname version;
+      inherit
+        pname
+        version
+        strictDeps
+        __structuredAttrs
+        ;
 
       outputs = [
         "out"
