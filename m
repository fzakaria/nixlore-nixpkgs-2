From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/flakes: move eachSystem from flake-utils
Date: Mon, 02 May 2022 10:56:15 +0000
Message-ID: <171235.patch.a7d58781a835@nixpkgs.nixlore.dev>
In-Reply-To: <171235@nixpkgs.nixlore.dev>
References: <171235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171235/commits/a7d58781a835a3c08685da681e407ac7c9335b06
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/flakes.nix | 53 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/lib/flakes.nix b/lib/flakes.nix
index 4dc027b6c9b3..f564f53cf461 100644
--- a/lib/flakes.nix
+++ b/lib/flakes.nix
@@ -19,4 +19,57 @@ rec {
     in
     self;
 
+
+  /* Builds a map from <attr>=value to <attr>.<system>=value for each system,
+     except for the `hydraJobs` attribute, where it maps the inner attributes,
+     from hydraJobs.<attr>=value to hydraJobs.<attr>.<system>=value.
+
+     Example:
+       eachSystem [ "x86_64-linux" "aarch64-linux" ] (system: { hello = 42; })
+       => { hello = { aarch64-linux = 42; x86_64-linux = 42; }; }
+  */
+  eachSystem = systems: f:
+    let
+      # Used to match Hydra's convention of how to define jobs. Basically transforms
+      #
+      #     hydraJobs = {
+      #       hello = <derivation>;
+      #       haskellPackages.aeson = <derivation>;
+      #     }
+      #
+      # to
+      #
+      #     hydraJobs = {
+      #       hello.x86_64-linux = <derivation>;
+      #       haskellPackages.aeson.x86_64-linux = <derivation>;
+      #     }
+      #
+      # if the given flake does `eachSystem [ "x86_64-linux" ] { ... }`.
+      pushDownSystem = system: merged:
+        builtins.mapAttrs
+          (name: value:
+            if ! (builtins.isAttrs value) then value
+            else if lib.isDerivation value then (merged.${name} or {}) // { ${system} = value; }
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
+                ${key} = (attrs.${key} or { })
+                  // (appendSystem key system ret);
+              }
+          ;
+        in
+        builtins.foldl' op attrs (builtins.attrNames ret);
+    in
+    builtins.foldl' op { } systems;
 }
