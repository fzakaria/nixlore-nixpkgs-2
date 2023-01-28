From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Sat, 28 Jan 2023 07:30:24 +0000
Message-ID: <213096.patch.08e058a2ccfe@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096/commits/08e058a2ccfecd7c9c73f6f9b2b07b87449b0cd6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows checking the equality of derivations whose meta-checks
fail.

A `throw` still occurs if you try to instantiate or build a
meta-check-failing derivation, or a derivation which uses such a
derivation as an `inputDrv`.
---
 pkgs/stdenv/generic/make-derivation.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 517cfc03aea5..27fdc582cde8 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -504,8 +504,14 @@ else let
 
 in
 
-lib.extendDerivation
-  validity.handled
+lib.customisation.extendDerivation'
+  {
+    # setting `conditionOutPath` to be trivially satisfied lets us
+    # compare meta-check-failing derivations for equality against
+    # each other without a `throw` occurring.
+    conditionOutPath = true;
+    conditionDrvPath = validity.handled;
+  }
   ({
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
