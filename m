From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] extendDerivation: Avoid passthru strictness issue
Date: Mon, 07 Feb 2022 10:41:39 +0000
Message-ID: <158461.patch.9f5c5286d7ea@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461/commits/9f5c5286d7ea0f1fb0304fd73d5914c8aee13f35
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "spine" of the package attrset had to evaluate passthru, which
makes it overly strict.
---
 lib/customisation.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d648cb06a680..efff89280ab8 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -147,10 +147,13 @@ rec {
 
       commonAttrs = drv
         // (builtins.listToAttrs outputsList)
-        // ({ all = map (x: x.value) outputsList; })
-        // lib.optionalAttrs (passthru?meta.mainProgram) {
-          exe = "${lib.getBin drv}/bin/${passthru.meta.mainProgram}";
-        }
+        // ({
+          all = map (x: x.value) outputsList;
+          exe =
+              if passthru?meta.mainProgram
+              then "${lib.getBin drv}/bin/${passthru.meta.mainProgram}"
+              else throw "Package ${drv.name} at ${passthru.meta.position} does not define meta.mainProgram, which is required for the exe attribute. If the package does not have an unambiguous main program, use \"\${pkg}/bin/command\" syntax instead.";
+          })
         // passthru;
 
       outputToAttrListElement = outputName:
