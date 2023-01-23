From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meta.hydraPlatforms: allow patterns
Date: Mon, 23 Jan 2023 01:15:03 +0000
Message-ID: <212194.patch.84a84eaf5388@nixpkgs.nixlore.dev>
In-Reply-To: <212194@nixpkgs.nixlore.dev>
References: <212194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212194/commits/84a84eaf5388b7cdbba472fd6ad25cc70c6a3e5e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix |  2 +-
 pkgs/top-level/release-lib.nix     | 10 ++++++----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..e2392e2ed45d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -273,7 +273,7 @@ let
     priority = int;
     pkgConfigModules = listOf str;
     platforms = listOf (either str (attrsOf anything));   # see lib.meta.platformMatch
-    hydraPlatforms = listOf str;
+    hydraPlatforms = platforms;
     broken = bool;
     unfree = bool;
     unsupported = bool;
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 38e6f8072776..f16baaa8e018 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -146,10 +146,12 @@ rec {
   /* Recursively map a (nested) set of derivations to an isomorphic
      set of meta.platforms values. */
   packagePlatforms = mapAttrs (name: value:
-      if isDerivation value then
-        value.meta.hydraPlatforms
-          or (lib.subtractLists (value.meta.badPlatforms or [])
-               (value.meta.platforms or [ "x86_64-linux" ]))
+      if isDerivation value
+      then if value?meta.hydraPlatforms
+           then lib.systems.doublesFromPatterns value.meta.hydraPlatforms
+           else (lib.subtractLists
+             (lib.systems.doublesFromPatterns (value.meta.badPlatforms or []))
+             (value.meta.platforms or [ "x86_64-linux" ]))
       else if value.recurseForDerivations or false || value.recurseForRelease or false then
         packagePlatforms value
       else
