From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] node-packages: Simplify & uniformise PUPEETER_EXECUTABLE_PATH
Date: Sat, 18 Sep 2021 12:55:08 +0000
Message-ID: <138418.patch.628d8a833209@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418/commits/628d8a8332095a6efb0d152ff6309ffd734380bd
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes things more readable & uniform (see inconsistent use of `.outPath`) and
robust against `chromium` becoming a multi-output package.

No functional change in the current state of nixpkgs:

	nix-repl> :l <nixpkgs>
	Added 14970 variables.

	nix-repl> "${pkgs.chromium}/bin/chromium"
	"/nix/store/4lrnzi90yv1fhlip0l26xb6p2n7402aj-chromium-93.0.4577.82/bin/chromium"

	nix-repl> "${pkgs.chromium.outPath}/bin/chromium"
	"/nix/store/4lrnzi90yv1fhlip0l26xb6p2n7402aj-chromium-93.0.4577.82/bin/chromium"

	nix-repl> lib.mainProgram pkgs.chromium
	"/nix/store/4lrnzi90yv1fhlip0l26xb6p2n7402aj-chromium-93.0.4577.82/bin/chromium"
---
 pkgs/development/node-packages/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 159625810bf0..4e3309988767 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, nodejs, stdenv, applyPatches, fetchFromGitHub, fetchpatch, fetchurl }:
+{ lib, pkgs, nodejs, stdenv, applyPatches, fetchFromGitHub, fetchpatch, fetchurl }:
 
 let
   since = (version: pkgs.lib.versionAtLeast nodejs.version version);
@@ -33,7 +33,7 @@ let
       '';
       postInstall = ''
         wrapProgram $out/bin/aws-azure-login \
-            --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium}/bin/chromium
+            --set PUPPETEER_EXECUTABLE_PATH ${lib.mainProgram pkgs.chromium}
       '';
     };
 
@@ -68,7 +68,7 @@ let
       '';
       postInstall = ''
         wrapProgram $out/bin/fast \
-          --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
+          --set PUPPETEER_EXECUTABLE_PATH ${lib.mainProgram pkgs.chromium}
       '';
     });
 
@@ -240,7 +240,7 @@ let
       '';
       postInstall = ''
         wrapProgram $out/bin/mmdc \
-        --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
+        --set PUPPETEER_EXECUTABLE_PATH ${lib.mainProgram pkgs.chromium}
       '';
     });
 
