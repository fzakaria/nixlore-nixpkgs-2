From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixpkgs.config: Also warn for unused defs if warnUndeclaredOptions
Date: Sat, 30 Apr 2022 11:01:03 +0000
Message-ID: <171014.patch.9020f1cf3e4a@nixpkgs.nixlore.dev>
In-Reply-To: <171014@nixpkgs.nixlore.dev>
References: <171014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171014/commits/9020f1cf3e4abf3dc62f6661f6808bd59ccd2976
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index ae132d69a4e9..20d70849b7ff 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -122,11 +122,16 @@ in {
     let t = lib.types.attrsOf lib.types.raw;
     in t // {
       merge = loc: defs:
-        lib.mapAttrs
-          (k: v: lib.warnIf config.warnUndeclaredOptions "undeclared Nixpkgs option set: config.${k}" v)
-          (t.merge loc defs);
+        let r = t.merge loc defs;
+        in r // { _undeclared = r; };
     };
 
   inherit options;
 
+  config = {
+    warnings = lib.optionals config.warnUndeclaredOptions (
+      lib.mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared
+    );
+  };
+
 }
