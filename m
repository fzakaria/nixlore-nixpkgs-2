From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/packages-config.nix: Correctly index package subsets delimited by dots
Date: Fri, 19 Feb 2021 11:55:09 +0000
Message-ID: <113680.patch.4060a6d3cd16@nixpkgs.nixlore.dev>
In-Reply-To: <113680@nixpkgs.nixlore.dev>
References: <113680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113680/commits/4060a6d3cd167bfaa77d91a92fad0635bd24251d
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index d0a71c43a962..d4532fe78251 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -8,10 +8,12 @@
   # purposes of the index.
   packageOverrides = super:
   let
+    inherit (super) lib;
     recurseIntoAttrs = sets:
-      super.lib.genAttrs
-        (builtins.filter (set: builtins.hasAttr set super) sets)
-        (set: super.recurseIntoAttrs (builtins.getAttr set super));
+      lib.genAttrs
+        # Recursively filter sets delimited by dots
+        (builtins.filter (set: builtins.foldl' (super: attr: if builtins.hasAttr attr super then super.${attr} else { }) super (lib.splitString "." set) != { }) sets)
+        (set: super.recurseIntoAttrs (builtins.foldl' (super: attr: super.${attr}) super (lib.splitString "." set)));
   in recurseIntoAttrs [
     "roundcubePlugins"
     "emscriptenfastcompPackages"
