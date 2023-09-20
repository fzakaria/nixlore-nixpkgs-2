From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Optionally write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 12:15:36 +0000
Message-ID: <256296.patch.df32b8cf971a@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296/commits/df32b8cf971ada5607b8e8faccddf808f1fcf43a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to generate SBOMs and filter derivations based on license
without relying on evaluation time information.

The downside is that changing meta attributes triggers a rebuild
(which shouldn't have much impact with CA derivations).

Another downside is disk space usage, for example pkgs.git closure
of .drv files goes from 3.8MB to 4.4MB.
---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 7a083660e449..5ef3191dfaa9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -131,7 +131,7 @@ let
   strictDeps ? if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform
 
 , enableParallelBuilding ? config.enableParallelBuildingByDefault
-
+, enablePropagateMeta ? false
 , meta ? {}
 , passthru ? {}
 , pos ? # position used in error messages and for meta.position
@@ -296,6 +296,9 @@ else let
        "__impureHostDeps" "__propagatedImpureHostDeps"
        "sandboxProfile" "propagatedSandboxProfile"]
        ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
+    // (lib.optionalAttrs (enablePropagateMeta && attrs ? meta)) {
+      metaJSON = builtins.toJSON attrs.meta;
+    }
     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
         let
