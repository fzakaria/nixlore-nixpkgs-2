From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/ananicy: add extraTypes, extraCgroups
Date: Sat, 08 Jul 2023 16:44:00 +0000
Message-ID: <242309.patch.b04a04929ccc@nixpkgs.nixlore.dev>
In-Reply-To: <242309@nixpkgs.nixlore.dev>
References: <242309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242309/commits/b04a04929cccfaabf811a8442b9b03da1c7ea9fe
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ananicy.nix | 32 ++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index d2287fba6afc..59fc98792843 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -6,6 +6,8 @@ let
   cfg = config.services.ananicy;
   configFile = pkgs.writeText "ananicy.conf" (generators.toKeyValue { } cfg.settings);
   extraRules = pkgs.writeText "extraRules" cfg.extraRules;
+  extraTypes = pkgs.writeText "extraTypes" cfg.extraTypes;
+  extraCgroups = pkgs.writeText "extraCgroups" cfg.extraCgroups;
   servicename = if ((lib.getName cfg.package) == (lib.getName pkgs.ananicy-cpp)) then "ananicy-cpp" else "ananicy";
 in
 {
@@ -48,7 +50,33 @@ in
             { "name": "fdupes", "type": "BG_CPUIO" }
           '''
         '';
-
+      };
+      extraTypes = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          Extra types in json format on separate lines. See:
+          <https://gitlab.com/ananicy-cpp/ananicy-cpp/#types>
+        '';
+        example = literalExpression ''
+          '''
+            {"type": "my_type", "nice": 19, "other_parameter": "value"}
+            {"type": "compiler", "nice": 19, "sched": "batch", "ioclass": "idle"}
+          '''
+        '';
+      };
+      extraCgroups = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          Extra cgroups in json format on separate lines. See:
+          <https://gitlab.com/ananicy-cpp/ananicy-cpp/#cgroups>
+        '';
+        example = literalExpression ''
+          '''
+            {"cgroup": "cpu80", "CPUQuota": 80}
+          '''
+        '';
       };
     };
   };
@@ -63,6 +91,8 @@ in
         rm $out/ananicy.conf
         cp ${configFile} $out/ananicy.conf
         ${optionalString (cfg.extraRules != "") "cp ${extraRules} $out/nixRules.rules"}
+        ${optionalString (cfg.extraTypes != "") "cp ${extraTypes} $out/nixTypes.types"}
+        ${optionalString (cfg.extraCgroups != "") "cp ${extraCgroups} $out/nixCgroups.cgroups"}
       '';
     };
 
