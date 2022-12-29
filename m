From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add wip script
Date: Thu, 29 Dec 2022 00:00:43 +0000
Message-ID: <208173.patch.70995f37739f@nixpkgs.nixlore.dev>
In-Reply-To: <208173@nixpkgs.nixlore.dev>
References: <208173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208173/commits/70995f37739f1075b2f34227109ee05467e6f057
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 opts-tags.nix | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 opts-tags.nix

diff --git a/opts-tags.nix b/opts-tags.nix
new file mode 100644
index 000000000000..cb90db165eaf
--- /dev/null
+++ b/opts-tags.nix
@@ -0,0 +1,49 @@
+let
+  lib = import ./lib;
+  nixos = import ./nixos/lib/eval-config.nix {
+    system = builtins.currentSystem;
+    modules = [ ];
+    declarationLocations = true;
+  };
+
+  testEm = lib.evalModules {
+    declarationLocations = true;
+    modules = [
+      ({ ... }: {
+        options = {
+          nya.nya = lib.mkOption {
+            description = "nya!";
+            type = lib.types.int;
+          };
+          nya.nyaaa = lib.mkOption {
+            description = "nyaaaaa!";
+            type = lib.types.int;
+          };
+        };
+      })
+    ];
+  };
+
+  locationToTagLine = name: loc:
+    # XXX: clearly we are getting some funny data for submodules.
+    # but i dont care. maybe it should be fixed.
+    let line = if loc ? line then loc.line else 1;
+    in
+    if loc != null then
+    "${name}\t${loc.file}\t${toString line}\n"
+    else "";
+
+  toTags = acc0: struct: (builtins.foldl'
+    (acc: name:
+      let item = struct.${name}; in
+      if item ? _type && item._type == "option" then
+        acc ++ builtins.map (locationToTagLine (builtins.toString item)) item.declarationsWithLocations
+      else toTags acc item
+    ) acc0
+    (builtins.attrNames struct));
+in
+{
+  inherit nixos lib testEm;
+  tags = builtins.concatStringsSep "" (builtins.sort builtins.lessThan (toTags [] nixos.options));
+  dl = lib.optionAttrSetToDocList nixos.options;
+}
