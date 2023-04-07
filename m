From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: allow arbitrary arguments
Date: Fri, 07 Apr 2023 17:01:48 +0000
Message-ID: <225184.patch.a1bcbf3b815b@nixpkgs.nixlore.dev>
In-Reply-To: <225184@nixpkgs.nixlore.dev>
References: <225184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225184/commits/a1bcbf3b815bae24216f1c7035ed285be5d3df07
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 006fc2aff923..533c05cd056b 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -42,7 +42,8 @@ lib.makeOverridable
 
 , passthru ? {}
 , meta ? {}
-}:
+, ...
+}@args:
 
 let
   builder = substituteAll {
@@ -51,7 +52,10 @@ let
   };
 in
 
-runCommand name
+runCommand name ({
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+  } // (removeAttrs args [ "extraOutputsToInstall" "name" "passAsFile" "paths" ]) //
   rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild
@@ -71,11 +75,10 @@ runCommand name
           (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
       priority = drv.meta.priority or 5;
     }) paths);
-    preferLocalBuild = true;
-    allowSubstitutes = false;
     # XXX: The size is somewhat arbitrary
-    passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
-  }
+    passAsFile = lib.optional (builtins.stringLength pkgs >= 128*1024) "pkgs"
+      ++ (lib.remove "pkgs" args.passAsFile or [ ]);
+  })
   ''
     ${buildPackages.perl}/bin/perl -w ${builder}
     eval "$postBuild"
