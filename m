From: "Robert Gerus" <ar@is-a.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kea: allow json includes with kea syntax
Date: Sun, 17 Sep 2023 20:08:53 +0000
Message-ID: <255742.patch.3a369a414012@nixpkgs.nixlore.dev>
In-Reply-To: <255742@nixpkgs.nixlore.dev>
References: <255742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255742/commits/3a369a4140123299311eb6e4a5b430fc52d4ce9e
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kea has its own special json syntax extension that allows one to include
external files, documented here
https://kea.readthedocs.io/en/kea-2.4.0/arm/config.html#json-syntax

The problem is that it's difficult (impossible?) to convince jq to
output this syntax, while I also didn't want to completely do away with
generating configuration files from Nix settings.
---
 nixos/modules/services/networking/kea.nix | 29 ++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 945f4113bd47..3662b4d4ac4d 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -9,8 +9,35 @@ with lib;
 let
   cfg = config.services.kea;
 
+  jsonWithKeaIncludes = {}: {
+
+    type = with lib; with types; let
+      valueType = nullOr (oneOf [
+        bool
+        int
+        float
+        str
+        path
+        (attrsOf valueType)
+        (listOf valueType)
+        (listOf keyAttrs)
+      ]) // {
+        description = "Kea JSON value";
+      };
+    in valueType;
+
+    generate = name: value: pkgs.callPackage ({ runCommand, jq, gnused }: runCommand name {
+      nativeBuildInputs = [ jq gnused ];
+      value = builtins.toJSON value;
+      passAsFile = [ "value" ];
+    } ''
+      jq . "$valuePath" | \
+        sed -r -e 's@["]__keaInclude ([^"]+)["]@<?include "\1"?>@g'> $out
+    '') {};
+  };
+
   xor = x: y: (!x && y) || (x && !y);
-  format = pkgs.formats.json {};
+  format = jsonWithKeaIncludes {};
 
   chooseNotNull = x: y: if x != null then x else y;
 
