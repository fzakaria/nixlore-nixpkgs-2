From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: ability to calls an external command
Date: Mon, 15 Jun 2020 14:02:44 +0000
Message-ID: <90490.patch.66d67b4df442@nixpkgs.nixlore.dev>
In-Reply-To: <90490@nixpkgs.nixlore.dev>
References: <90490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90490/commits/66d67b4df4421a1e57c16d5139290577512ad9e9
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #90488.
---
 nixos/modules/security/pam.nix | 45 ++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 688344852aeb..c75911b6b978 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -307,6 +307,48 @@ let
         '';
       };
 
+      externalCommand = mkOption {
+        default = null;
+        type = types.nullOr (types.submodule {
+          options = {
+
+            type = mkOption {
+              type = types.enum [ "account" "auth" "password" "session" ];
+              example = "session";
+              description = ''
+                The type is the management group that the rule corresponds to.
+              '';
+            };
+
+            control = mkOption {
+              type = types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ];
+              example = "required";
+              description = ''
+                The behavior of the PAM-API should the module fail to succeed in its authentication task.
+              '';
+            };
+
+            command = mkOption {
+              type = types.path;
+              description = ''
+                Command to call
+              '';
+            };
+
+          };
+        });
+        example = literalExample ''
+          {
+            type = "session";
+            control = "required";
+            command = /path/to/command
+          }
+        '';
+        description = ''
+          External command to call with pam_exec.
+        '';
+      };
+
       text = mkOption {
         type = types.nullOr types.lines;
         description = "Contents of the PAM service file.";
@@ -463,6 +505,9 @@ let
               "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
           ${optionalString (config.virtualisation.lxc.lxcfs.enable)
                "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
+
+          ${optionalString (cfg.externalCommand != null)
+              "${cfg.externalCommand.type} ${cfg.externalCommand.control} pam_exec.so ${cfg.externalCommand.command}"}
         '');
     };
 
