From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/82] haskellPackages: small formatting fix to versionedCompilerJobs in release-haskell.nix
Date: Mon, 13 Mar 2023 10:47:57 +0000
Message-ID: <220972.patch.0d364a011711@nixpkgs.nixlore.dev>
In-Reply-To: <220972@nixpkgs.nixlore.dev>
References: <220972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220972/commits/0d364a0117111c1677f0685a9ec3cca38d9608b3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index dadace6eff7e..10673a02ad1d 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -128,13 +128,13 @@ let
   # ```
   versionedCompilerJobs = config: mapTestOn {
     haskell.packages =
-      (lib.mapAttrs (
-        ghc: jobs:
-        lib.filterAttrs (
-          jobName: platforms:
-          lib.elem ghc (config."${jobName}" or [])
-        ) jobs
-      ) compilerPlatforms);
+      lib.mapAttrs
+        (ghc: jobs:
+          lib.filterAttrs
+            (jobName: platforms: lib.elem ghc (config."${jobName}" or []))
+            jobs
+        )
+        compilerPlatforms;
   };
 
   # hydra jobs for `pkgs` of which we import a subset of
