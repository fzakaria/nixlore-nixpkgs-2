From: "Paul Schyska" <paul@schyska.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atop: Don't break backwards-compatibility by rendering atoprc if configured without the need to atop.enable
Date: Mon, 31 May 2021 18:59:45 +0000
Message-ID: <125116.patch.f2b4568c6140@nixpkgs.nixlore.dev>
In-Reply-To: <125116@nixpkgs.nixlore.dev>
References: <125116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125116/commits/f2b4568c6140b25b09af64e1484d2012f8cf466c
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/NixOS/nixpkgs/pull/123053#issuecomment-851521286
---
 nixos/modules/programs/atop.nix | 23 +++++++++++++----------
 nixos/tests/atop.nix            | 28 ++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
index b45eb16e3eaf..1b14f1ccccb4 100644
--- a/nixos/modules/programs/atop.nix
+++ b/nixos/modules/programs/atop.nix
@@ -102,7 +102,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable (
+  config = mkMerge [
+    (mkIf cfg.enable (
     let
       atop =
         if cfg.atopgpu.enable then
@@ -111,14 +112,6 @@ in
           cfg.package;
     in
     {
-      environment.etc = mkIf (cfg.settings != { }) {
-        atoprc.text = concatStrings
-          (mapAttrsToList
-            (n: v: ''
-              ${n} ${toString v}
-            '')
-            cfg.settings);
-      };
       environment.systemPackages = [ atop (lib.mkIf cfg.netatop.enable cfg.netatop.package) ];
       boot.extraModulePackages = [ (lib.mkIf cfg.netatop.enable cfg.netatop.package) ];
       systemd =
@@ -143,6 +136,16 @@ in
         };
       security.wrappers =
         lib.mkIf cfg.setuidWrapper.enable { atop = { source = "${atop}/bin/atop"; }; };
+    }))
+    {
+      environment.etc = mkIf (cfg.settings != { }) {
+        atoprc.text = concatStrings
+          (mapAttrsToList
+            (n: v: ''
+              ${n} ${toString v}
+            '')
+            cfg.settings);
+      };
     }
-  );
+  ];
 }
diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
index 1f8b005041f0..b1af993264e5 100644
--- a/nixos/tests/atop.nix
+++ b/nixos/tests/atop.nix
@@ -19,6 +19,10 @@ let assertions = rec {
         else:
             machine.require_unit_state("${name}", "${state}")
   '';
+  absent = ''
+    with subtest("atop should be absent"):
+        machine.fail("atop -V")
+  '';
   version = ''
     import re
 
@@ -233,4 +237,28 @@ in
       (atopgpu true)
     ];
   };
+
+  # If the user only specified programs.atop.settings, the module should just render
+  # atoprc.
+  backwardsCompat = makeTest {
+    name = "atop-backwardsCompat";
+    machine = {
+      programs.atop = {
+        settings = {
+          flags = "faf1";
+          interval = 2;
+        };
+      };
+    };
+    testScript = with assertions;
+      builtins.concatStringsSep "\n" [
+        absent
+        (atoprc "flags faf1\\ninterval 2\\n")
+        (atopService false)
+        (atopRotateTimer false)
+        (atopacctService false)
+        (netatop false)
+        (atopgpu false)
+      ];
+  };
 }
