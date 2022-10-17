From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allAliases: init
Date: Mon, 17 Oct 2022 13:03:51 +0000
Message-ID: <196419.patch.d6f41ba89553@nixpkgs.nixlore.dev>
In-Reply-To: <196419@nixpkgs.nixlore.dev>
References: <196419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196419/commits/d6f41ba895538e848ff5c2390bffd4c8a79ba439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow generic dependency injection code to avoid aliases, e.g.

    getPkg = name:
      if ! pkgs?allAliases.${name}
      then pkgs.${name}
      else ...
---
 pkgs/top-level/stage.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e78197bd0363..7cc540d27873 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -154,7 +154,22 @@ let
       res self super;
     in res;
 
-  aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
+  aliases = self: super:
+    if config.allowAliases
+      then
+        let aliases = import ./aliases.nix lib self super;
+        in aliases // {
+
+          /* Allow generic dependency injection code to avoid aliases, e.g.
+
+              getPkg = name:
+                if ! pkgs?allAliases.${name}
+                then pkgs.${name}
+                else ...
+           */
+          allAliases = lib.mapAttrs (k: v: null) aliases;
+        }
+      else { allAliases = {}; };
 
   # stdenvOverrides is used to avoid having multiple of versions
   # of certain dependencies that were used in bootstrapping the
