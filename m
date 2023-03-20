From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] (appliedSuggestionsFrom roberth [(removed import) (added documentingComments)])
Date: Mon, 20 Mar 2023 09:01:46 +0000
Message-ID: <222155.patch.54766d1585ce@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/54766d1585ce005683862b2109fb6b2668817d6c
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix       | 2 +-
 flakeModule.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index f369674a072d..3051d3e4ebdb 100644
--- a/flake.nix
+++ b/flake.nix
@@ -59,6 +59,6 @@
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
 
-      flakeModules.default = import ./flakeModule.nix;
+      flakeModules.default = ./flakeModule.nix;
     };
 }
diff --git a/flakeModule.nix b/flakeModule.nix
index f26c02c3eb25..c057fe9587d6 100644
--- a/flakeModule.nix
+++ b/flakeModule.nix
@@ -10,11 +10,13 @@ let
     merge = _loc: defs:
       let
         logWarning =
+          # TODO: do not warn when lib.mkOrder/mkBefore/mkAfter are used unambiguously
           if builtins.length defs > 1
           then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
           else null;
         overlays =
           map (x: x.value)
+            # TODO: lib.warnIf to replace the seq + if
             (builtins.seq
               logWarning
               defs);
