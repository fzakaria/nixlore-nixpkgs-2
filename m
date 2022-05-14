From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add 'eachSystem' and 'mkApp' funcitons
Date: Sat, 14 May 2022 11:40:43 +0000
Message-ID: <173006.patch.549198aba426@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006/commits/549198aba4264f838db9a4bd4d40ef48c91844c0
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/flakes.nix | 82 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 81 insertions(+), 1 deletion(-)

diff --git a/lib/flakes.nix b/lib/flakes.nix
index 4dc027b6c9b3..7b1a060474e9 100644
--- a/lib/flakes.nix
+++ b/lib/flakes.nix
@@ -1,6 +1,9 @@
 { lib }:
 
-rec {
+let
+  inherit (lib) isDerivation exec;
+  inherit (builtins) isAttrs mapAttrs attrNames foldl';
+in rec {
 
   /* imports a flake.nix without acknowledging its lock file, useful for
     referencing subflakes from a parent flake. The second argument allows
@@ -19,4 +22,81 @@ rec {
     in
     self;
 
+  /*
+    Builds a map from <attr>=value to <attr>.<system>=value for each system,
+    except for the `hydraJobs` attribute, where it maps the inner attributes,
+    from hydraJobs.<attr>=value to hydraJobs.<attr>.<system>=value.
+  */
+  eachSystem = systems: f:
+    let
+
+      /*
+        Used to match Hydra's convention of how to define jobs. Basically transforms
+
+            hydraJobs = {
+              hello = <derivation>;
+              haskellPackages.aeson = <derivation>;
+            }
+
+        to
+
+            hydraJobs = {
+              hello.x86_64-linux = <derivation>;
+              haskellPackages.aeson.x86_64-linux = <derivation>;
+            }
+
+        if the given flake does `eachSystem [ "x86_64-linux" ] { ... }`.
+      */
+      pushDownSystem = system: merged:
+        mapAttrs
+          (name: value:
+            if ! (isAttrs value) then value
+            else if isDerivation value then (merged.${name} or {}) // { ${system} = value; }
+            else pushDownSystem system (merged.${name} or {}) value);
+
+      # Merge together the outputs for all systems.
+      op = attrs: system:
+        let
+          ret = f system;
+          op = attrs: key:
+            let
+              appendSystem = key: system: ret:
+                if key == "hydraJobs"
+                  then (pushDownSystem system (attrs.hydraJobs or {}) ret.hydraJobs)
+                  else { ${system} = ret.${key}; };
+            in attrs //
+              {
+                ${key} = (attrs.${key} or { }) // (appendSystem key system ret);
+              }
+          ;
+        in
+        foldl' op attrs (attrNames ret);
+    in
+    foldl' op { } systems
+  ;
+
+  /*
+    Returns the structure used by `nix app`
+
+    Example:
+      mkApp neovim
+      => { type = "app"; program = "/nix/store/.../bin/nvim"; }
+  */
+  mkApp = drv: {
+    type = "app";
+    program = exec drv;
+  };
+
+  /*
+    Returns the structure used by `nix app`
+
+    Example:
+      mkApp libnotify "notify-send"
+      => { type = "app"; program = "/nix/store/.../bin/notify-send"; }
+  */
+  mkApp' = drv: binName: {
+    type = "app";
+    program = "${drv}/bin/${binName}";
+  };
+
 }
