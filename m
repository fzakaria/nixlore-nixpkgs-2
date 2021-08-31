From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allows for chained packages
Date: Tue, 31 Aug 2021 04:11:42 +0000
Message-ID: <136263.patch.07beee6d3971@nixpkgs.nixlore.dev>
In-Reply-To: <136263@nixpkgs.nixlore.dev>
References: <136263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136263/commits/07beee6d3971415cf9ad50926842916091f05234
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix |  1 +
 pkgs/top-level/stage.nix   | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3a2c62af78ff..bf5339fed711 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -33,6 +33,7 @@ in
   ### Deprecated aliases - for backward compatibility
 
 mapAliases ({
+  "+" = pkgsMerge;
   PPSSPP = ppsspp; # added 2017-10-01
   QmidiNet = qmidinet;  # added 2016-05-22
   accounts-qt = libsForQt5.accounts-qt; # added 2015-12-19
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index b01ef584d206..5a588a35934b 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -253,6 +253,22 @@ let
         gcc.abi = "elfv2";
       };
     });
+
+    pkgsMerge = let
+      gen = name: paths: self.buildEnv {
+        inherit name paths;
+        ignoreCollisions = true;
+        meta.mainProgram = let last = self.lib.last paths;
+          in last.meta.mainProgram or (builtins.parseDrvName last.name).name;
+
+        # Use lists not attrsets because order matters
+        passthru = builtins.mapAttrs (n: v:
+          gen (if builtins.length paths > 5
+            then "merged-environment"
+            else name + "-${n}") (paths ++ [v])
+        ) self;
+      };
+      in gen "merged" [];
   };
 
   # The complete chain of package set builders, applied from top to bottom.
