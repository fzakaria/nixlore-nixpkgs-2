From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] build-support/buildenv: use lib.derivations.outputsFor
Date: Thu, 14 Sep 2023 10:01:41 +0000
Message-ID: <255086.patch.33868e478db9@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086/commits/33868e478db993e2a5be3bbb7df3a13b5b01f8e9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 560f59bcce7d..ad4f718b23b1 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -57,23 +57,22 @@ runCommand name
             nativeBuildInputs buildInputs;
     pkgs = builtins.toJSON (map (drv: {
       paths =
-        # First add the usual output(s): respect if user has chosen explicitly,
-        # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
-        # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
-        # aren't expected to have multiple outputs.
-        (if (! drv ? outputSpecified || ! drv.outputSpecified)
-            && drv.meta.outputsToInstall or null != null
-          then map (outName: drv.${outName}) drv.meta.outputsToInstall
-          else [ drv ])
-        # Add any extra outputs specified by the caller of `buildEnv`.
-        ++ lib.filter (p: p!=null)
-          (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
+        if lib.isDerivation drv then
+          lib.filter (p: p != null) (
+            map (outName: drv.${outName} or null)
+                ((lib.outputsFor drv) ++ extraOutputsToInstall)
+          )
+        # In some places, the outPath is passed as a string instead of
+        # the actual derivation in order to avoid all outputs listed in
+        # extraOutputsToInstall being added for those derivations.
+        else if lib.isString drv then [ drv ]
+        else lib.warnIf (drv != null) "buildenv.nix: unexpected value of type ${lib.nixType drv}" [ ];
       priority = drv.meta.priority or 5;
     }) paths);
     preferLocalBuild = true;
     allowSubstitutes = false;
     # XXX: The size is somewhat arbitrary
-    passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
+    passAsFile = if lib.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
   }
   ''
     ${buildPackages.perl}/bin/perl -w ${builder}
