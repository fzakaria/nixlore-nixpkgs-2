From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/release-haskell.nix: add aggregate job of all pkgs with maintainers
Date: Sat, 01 May 2021 16:40:38 +0000
Message-ID: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
In-Reply-To: <121407@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407/commits/233682cf1e5b06f2d31df3657172690fbda5372d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index ac89af71b51e..bf09485fa0db 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -71,6 +71,12 @@ let
     gitAndTools = packagePlatforms pkgs.gitAndTools;
   };
 
+  # names of packages in an attribute set that are maintained
+  maintainedPkgNames = set: builtins.attrNames
+    (lib.filterAttrs (
+      _: v: builtins.length (v.meta.maintainers or []) > 0
+    ) set);
+
   jobs = mapTestOn {
     haskellPackages = packagePlatforms pkgs.haskellPackages;
     haskell.compiler = packagePlatforms pkgs.haskell.compiler;
@@ -196,6 +202,17 @@ let
         jobs.haskellPackages.hsyslog
       ];
     };
+    maintained = pkgs.releaseTools.aggregate {
+      name = "maintained-haskell-packages";
+      meta = {
+        description = "Aggregate jobset of all haskell packages with a maintainer";
+        maintainers = lib.teams.haskell.members;
+      };
+      constituents = accumulateDerivations
+        (builtins.map
+          (name: jobs.haskellPackages."${name}")
+          (maintainedPkgNames pkgs.haskellPackages));
+    };
   };
 
 in jobs
