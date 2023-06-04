From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] azure: Add option to execute userdata at boot
Date: Sun, 04 Jun 2023 08:48:32 +0000
Message-ID: <235902.patch.8f9cff2bcafd@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/8f9cff2bcafd15e7408a6f428544a7177380802e
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/nixos/modules/virtualisation/azure.nix b/nixos/modules/virtualisation/azure.nix
index 7c5027e51b89..0dec951124f8 100644
--- a/nixos/modules/virtualisation/azure.nix
+++ b/nixos/modules/virtualisation/azure.nix
@@ -11,6 +11,16 @@ in {
       description = "Allow access for ssh authorized keys in azure vm metadata.";
       default = true;
     };
+
+    executeUserData = mkOption {
+      type = bool;
+      description = ''
+        Execute userdata from azure metadata at startup.
+        For example you can add "nix --experimental-features 'nix-command flakes' run nixpkgs#hello"
+        to userdata in azure metadata, to run hello world at start up.
+      '';
+      default = false;
+    };
   };
 
   config = mkMerge [
@@ -94,5 +104,48 @@ in {
 
     services.openssh.authorizedKeysCommand = "/etc/ssh/get-authorized-keys-from-azure";
   }))
+
+  (mkIf cfg.executeUserData {
+    systemd.services.azure-execute-userdata = let
+      execute-userdata = pkgs.writeShellApplication {
+          name = "execute-userdata";
+          runtimeInputs = with pkgs; [ curl coreutils config.nix.package config.system.build.nixos-rebuild ];
+          text = ''
+            userData=$(curl --retry 6 --retry-all-errors -H Metadata:true --noproxy "*"\
+              "http://169.254.169.254/metadata/instance/compute/userData?api-version=2021-10-01&format=text"\
+            | base64 --decode)
+
+            if [ -n "$userData" ]
+            then
+	            echo "Execute azure userdata"
+              eval "$userData"
+            else
+              echo "Azure userdata is empty"
+            fi
+          '';
+        };
+    in {
+      description = "Execute userdata from azure metadata";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+
+      path = [ execute-userdata ];
+
+      environment = {
+        # For nix-shell, nix-buld, ..,
+        NIX_PATH = "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos";
+      };
+
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+
+      script = ''
+        execute-userdata
+      '';
+    };
+  })
   ];
 }
