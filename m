From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] checkpointedBuilds: add usage example based on virtualbox
Date: Thu, 07 Apr 2022 09:50:14 +0000
Message-ID: <167670.patch.8beb56244d6b@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/8beb56244d6baf34bc5fbf010e79243fe59b6394
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-incremental.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
index b2a4fd461709..b8402b8aadff 100644
--- a/pkgs/build-support/build-incremental.nix
+++ b/pkgs/build-support/build-incremental.nix
@@ -2,10 +2,20 @@
 rec {
   /* Prepare a derivation for local builds.
     *
-    * This function adds an additional outout for a derivation,
+    * This function adds an additional output for a derivation,
     * containing the build output.
     * The build output can be used later to allow incremental builds
     * by passing the `buildOut` output to the `mkIncrementalBuild` function.
+    *
+    * To build a project incrementaly follow these steps:
+    * - run prepareIncrementalBuild on the desired derivation
+    *   e.G `buildOutput = (pkgs.buildIncremental.prepareIncrementalBuild pkgs.virtualbox).buildOut;`
+    * - change something you want in the sources of the package( e.G using source override)
+    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
+    *      src = path/to/vbox/sources;
+    *   }
+    * - use `mkIncrementalBuild changedVBox buildOutput`
+    * - enjoy shorter build times
   */
   prepareIncrementalBuild = drv: drv.overrideAttrs (old: {
     outputs = (old.outputs or [ "out" ]) ++ [ "buildOut" ];
