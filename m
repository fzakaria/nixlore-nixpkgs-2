From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dysnomia: add types
Date: Sun, 24 Jan 2021 12:12:25 +0000
Message-ID: <110679.patch.ac46e2fd7ce5@nixpkgs.nixlore.dev>
In-Reply-To: <110679@nixpkgs.nixlore.dev>
References: <110679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110679/commits/ac46e2fd7ce5453177919b258c9e5509739cb387
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dysnomia.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index eb94791fbbff..39578d4ccf9a 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -103,30 +103,36 @@ in
 
       properties = mkOption {
         description = "An attribute set in which each attribute represents a machine property. Optionally, these values can be shell substitutions.";
+        type = types.attrsOf types.str;
         default = {};
       };
 
       containers = mkOption {
         description = "An attribute set in which each key represents a container and each value an attribute set providing its configuration properties";
+        type = types.attrsOf types.attrs;
         default = {};
       };
 
       components = mkOption {
         description = "An atttribute set in which each key represents a container and each value an attribute set in which each key represents a component and each value a derivation constructing its initial state";
         default = {};
+        type = types.attrsOf types.attrs;
       };
 
       extraContainerProperties = mkOption {
         description = "An attribute set providing additional container settings in addition to the default properties";
         default = {};
+        type = types.attrsOf types.attrs;
       };
 
       extraContainerPaths = mkOption {
         description = "A list of paths containing additional container configurations that are added to the search folders";
+        type = types.listOf types.path;
         default = [];
       };
 
       extraModulePaths = mkOption {
+        type = types.listOf types.path;
         description = "A list of paths containing additional modules that are added to the search folders";
         default = [];
       };
