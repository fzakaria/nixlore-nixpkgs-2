From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] extendDerivation: Set exe to getBin + mainProgram if available
Date: Mon, 07 Feb 2022 10:41:38 +0000
Message-ID: <158461.patch.f0875a5acf28@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461/commits/f0875a5acf2820e01dd131b7859cc4b8b20514d4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 234a528527d3..d648cb06a680 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -145,8 +145,13 @@ rec {
     let
       outputs = drv.outputs or [ "out" ];
 
-      commonAttrs = drv // (builtins.listToAttrs outputsList) //
-        ({ all = map (x: x.value) outputsList; }) // passthru;
+      commonAttrs = drv
+        // (builtins.listToAttrs outputsList)
+        // ({ all = map (x: x.value) outputsList; })
+        // lib.optionalAttrs (passthru?meta.mainProgram) {
+          exe = "${lib.getBin drv}/bin/${passthru.meta.mainProgram}";
+        }
+        // passthru;
 
       outputToAttrListElement = outputName:
         { name = outputName;
