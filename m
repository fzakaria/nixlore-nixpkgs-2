From: "Lukas Epple" <lukas.epple@possehl-analytics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: assert that publicHostKey is supported
Date: Wed, 09 Feb 2022 10:51:33 +0000
Message-ID: <158770.patch.81c76e5f903c@nixpkgs.nixlore.dev>
In-Reply-To: <158770@nixpkgs.nixlore.dev>
References: <158770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158770/commits/81c76e5f903c9f424d93503f6580526bad5838af
X-GitHub-Login: l-epple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 268157dc83f8, using Nix < 2.4 and setting publicHostKey will lead
to nothing happening with any sort of user feedback which is not
desireable.
---
 nixos/modules/services/misc/nix-daemon.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index ea57292fc4bf..27d2ebc99ba2 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -690,7 +690,9 @@ in
     };
 
     assertions =
-      let badMachine = m: m.system == null && m.systems == [ ];
+      let
+        badMachine = m: m.system == null && m.systems == [ ];
+        machineWithKey = m: m.publicHostKey != null;
       in
       [
         {
@@ -704,6 +706,12 @@ in
             (map (m: m.hostName)
               (filter (badMachine) cfg.buildMachines)));
         }
+        {
+          assertion = any machineWithKey cfg.buildMachines -> isNixAtLeast "2.4pre";
+          message = ''
+            The nix.buildMachines.*.publicHostKey option only works with Nix >= 2.4.
+          '';
+        }
       ];
 
     systemd.packages = [ nixPackage ];
