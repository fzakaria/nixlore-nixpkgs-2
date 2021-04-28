From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] virtualisation.lxc: indent config
Date: Wed, 28 Apr 2021 02:26:23 +0000
Message-ID: <120965.patch.b9df9ca2c4bd@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965/commits/b9df9ca2c4bd21f89a1fcbfc3a1c9f65077fada2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/lxc-container.nix  | 90 ++++++++++---------
 1 file changed, 46 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index a6f82e4436f3..3b70ed14f550 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -7,48 +7,50 @@ with lib;
     ../profiles/docker-container.nix # FIXME, shouldn't include something from profiles/
   ];
 
-  system.build.tarball = mkForce (pkgs.callPackage ../../lib/make-system-tarball.nix {
-    extraArgs = "--owner=0";
-
-    storeContents = [
-      config.system.build.toplevel
-    ];
-
-    contents = [
-      {
-        source = pkgs.writeText "metadata.yaml" ''
-          architecture: ${builtins.elemAt (builtins.match "^([a-z0-9_]+).+" (toString pkgs.system)) 0}
-          creation_date: 0
-          properties:
-            description: NixOS ${config.system.nixos.codeName} ${config.system.nixos.label} ${pkgs.system}
-            os: nixos
-            release: ${config.system.nixos.codeName}
-        '';
-        target = "/metadata.yaml";
-      }
-      {
-        source = config.system.build.toplevel + "/init";
-        target = "/sbin/init";
-      }
-    ];
-
-    extraCommands = "mkdir -p proc sys dev";
-  });
-
-  # Allow the user to login as root without password.
-  users.users.root.initialHashedPassword = mkOverride 150 "";
-
-  # Some more help text.
-  services.getty.helpLine =
-    ''
-
-      Log in as "root" with an empty password.
-    '';
-
-  # Containers should be light-weight, so start sshd on demand.
-  services.openssh.enable = mkDefault true;
-  services.openssh.startWhenNeeded = mkDefault true;
-
-  # Allow ssh connections
-  networking.firewall.allowedTCPPorts = [ 22 ];
+  config = {
+    system.build.tarball = mkForce (pkgs.callPackage ../../lib/make-system-tarball.nix {
+      extraArgs = "--owner=0";
+
+      storeContents = [
+        config.system.build.toplevel
+      ];
+
+      contents = [
+        {
+          source = pkgs.writeText "metadata.yaml" ''
+            architecture: ${builtins.elemAt (builtins.match "^([a-z0-9_]+).+" (toString pkgs.system)) 0}
+            creation_date: 0
+            properties:
+              description: NixOS ${config.system.nixos.codeName} ${config.system.nixos.label} ${pkgs.system}
+              os: nixos
+              release: ${config.system.nixos.codeName}
+          '';
+          target = "/metadata.yaml";
+        }
+        {
+          source = config.system.build.toplevel + "/init";
+          target = "/sbin/init";
+        }
+      ];
+
+      extraCommands = "mkdir -p proc sys dev";
+    });
+
+    # Allow the user to login as root without password.
+    users.users.root.initialHashedPassword = mkOverride 150 "";
+
+    # Some more help text.
+    services.getty.helpLine =
+      ''
+
+        Log in as "root" with an empty password.
+      '';
+
+    # Containers should be light-weight, so start sshd on demand.
+    services.openssh.enable = mkDefault true;
+    services.openssh.startWhenNeeded = mkDefault true;
+
+    # Allow ssh connections
+    networking.firewall.allowedTCPPorts = [ 22 ];
+  };
 }
