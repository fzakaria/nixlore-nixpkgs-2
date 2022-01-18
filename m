From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/nixos-containers: add forceHostPath option for bindMounts
Date: Tue, 18 Jan 2022 15:05:53 +0000
Message-ID: <155486.patch.669a202313cd@nixpkgs.nixlore.dev>
In-Reply-To: <155486@nixpkgs.nixlore.dev>
References: <155486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155486/commits/669a202313cdae451b2025c241f64ecaf463bcc6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/nixos-containers.nix        | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)
 mode change 100644 => 100755 nixos/modules/virtualisation/nixos-containers.nix

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
old mode 100644
new mode 100755
index 0838a57f0f37..0dfb6c5107b7
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -168,7 +168,14 @@ let
         ${containerInit cfg} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
     '';
 
-  preStartScript = cfg:
+  preStartScript = let
+    mkForceHostPath = d: "mkdir -p ${d.hostPath}";
+    mkForceHostPaths = bs:
+      concatStringsSep "\n"
+        (map mkForceHostPath
+          (lib.filter (d: d.hostPath != null && d.forceHostPath)
+            (lib.attrValues bs)));
+  in cfg:
     ''
       # Clean up existing machined registration and interfaces.
       machinectl terminate "$INSTANCE" 2> /dev/null || true
@@ -184,6 +191,9 @@ let
           "ip link del dev ${name} 2> /dev/null || true "
         ) cfg.extraVeths
       )}
+
+      # Mkdir all hostPath-binds when forceHostPath is set
+      ${mkForceHostPaths cfg.bindMounts}
    '';
 
   postStartScript = (cfg:
@@ -296,6 +306,11 @@ let
         type = types.nullOr types.str;
         description = "Location of the host path to be mounted.";
       };
+      forceHostPath = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Determine whether the host path should be created if non-existent.";
+      };
       isReadOnly = mkOption {
         default = true;
         type = types.bool;
@@ -426,6 +441,7 @@ let
   dummyConfig =
     {
       extraVeths = {};
+      bindMounts = {};
       additionalCapabilities = [];
       ephemeral = false;
       timeoutStartSec = "1min";
