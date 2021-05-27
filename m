From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/darwin: remove gnu-config from extraNativeBuildInputs
Date: Thu, 27 May 2021 05:36:12 +0000
Message-ID: <124570.patch.da909479c9f0@nixpkgs.nixlore.dev>
In-Reply-To: <124570@nixpkgs.nixlore.dev>
References: <124570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124570/commits/da909479c9f0614f60d4cdf1a2d751c844c53454
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should only have been part of allowedRequisites.
---
 pkgs/stdenv/darwin/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index efa19d2783e7..36aecdb793a6 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -145,14 +145,14 @@ in rec {
 
         inherit config shell extraBuildInputs;
 
-        extraNativeBuildInputs = extraNativeBuildInputs ++ lib.optionals doUpdateAutoTools [
-          last.pkgs.updateAutotoolsGnuConfigScriptsHook last.pkgs.gnu-config
-        ];
+        extraNativeBuildInputs = extraNativeBuildInputs
+          ++ lib.optionals doUpdateAutoTools [ last.pkgs.updateAutotoolsGnuConfigScriptsHook ];
 
         allowedRequisites = if allowedRequisites == null then null else allowedRequisites ++ [
           cc.expand-response-params cc.bintools
         ] ++ lib.optionals doUpdateAutoTools [
-          last.pkgs.updateAutotoolsGnuConfigScriptsHook last.pkgs.gnu-config
+          last.pkgs.updateAutotoolsGnuConfigScriptsHook
+          last.pkgs.gnu-config
         ] ++ lib.optionals doSign [
           last.pkgs.darwin.postLinkSignHook
           last.pkgs.darwin.sigtool
