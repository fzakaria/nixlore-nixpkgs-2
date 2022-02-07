From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] extendDerivation: Remove redundant parentheses
Date: Mon, 07 Feb 2022 10:41:44 +0000
Message-ID: <158461.patch.a82043b14126@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461/commits/a82043b14126a92147fabffeeeed46a2054ac0fb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ce7bd9dbbf97..ca423a523f51 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -146,14 +146,14 @@ rec {
       outputs = drv.outputs or [ "out" ];
 
       commonAttrs = drv
-        // (builtins.listToAttrs outputsList)
-        // ({
+        // builtins.listToAttrs outputsList
+        // {
           all = map (x: x.value) outputsList;
           exe =
               if passthru?meta.mainProgram
               then "${lib.getBin drv}/bin/${passthru.meta.mainProgram}"
               else drv.exe or (throw "Package ${drv.name} at ${passthru.meta.position} does not define meta.mainProgram, which is required for the exe attribute. If the package does not have an unambiguous main program, use \"\${pkg}/bin/command\" syntax instead.");
-          })
+          }
         // passthru;
 
       outputToAttrListElement = outputName:
