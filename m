From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] extendDerivation: Reduce derivation attrs pollution
Date: Mon, 07 Feb 2022 10:41:43 +0000
Message-ID: <158461.patch.56996be82b15@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461/commits/56996be82b15398bb11975c78498d13497070546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations that define a regular `exe` attribute but not a
`meta.mainProgram` will behave exactly the same again.
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index efff89280ab8..ce7bd9dbbf97 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -152,7 +152,7 @@ rec {
           exe =
               if passthru?meta.mainProgram
               then "${lib.getBin drv}/bin/${passthru.meta.mainProgram}"
-              else throw "Package ${drv.name} at ${passthru.meta.position} does not define meta.mainProgram, which is required for the exe attribute. If the package does not have an unambiguous main program, use \"\${pkg}/bin/command\" syntax instead.";
+              else drv.exe or (throw "Package ${drv.name} at ${passthru.meta.position} does not define meta.mainProgram, which is required for the exe attribute. If the package does not have an unambiguous main program, use \"\${pkg}/bin/command\" syntax instead.");
           })
         // passthru;
 
