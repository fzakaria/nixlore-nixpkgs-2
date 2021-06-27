From: "Jack Michaud" <jack@lomz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duplicati: add parameters-file option
Date: Sun, 27 Jun 2021 16:41:51 +0000
Message-ID: <128392.patch.925549cf7445@nixpkgs.nixlore.dev>
In-Reply-To: <128392@nixpkgs.nixlore.dev>
References: <128392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128392/commits/925549cf74454c22d82e0bfb2d831d736b9a7936
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows specifying any parameter to the duplicati command
---
 nixos/modules/services/backup/duplicati.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
index cf5aebdecd28..bb47eab87304 100644
--- a/nixos/modules/services/backup/duplicati.nix
+++ b/nixos/modules/services/backup/duplicati.nix
@@ -35,10 +35,25 @@ in
           Run as root with special care.
         '';
       };
+
+      parameters = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          This option can be used to store some or all of the options given to the
+          commandline client.
+          Each line in this option should be of the format --option=value.
+          The options in this file take precedence over the options provided
+          through command line arguments.
+          <link xlink:href="https://duplicati.readthedocs.io/en/latest/06-advanced-options/#parameters-file">Duplicati docs: parameters-file</link>
+        '';
+      };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = let
+    parametersFile = pkgs.writeText "duplicati-parameters" cfg.parameters;
+  in mkIf cfg.enable {
     environment.systemPackages = [ pkgs.duplicati ];
 
     systemd.services.duplicati = {
@@ -49,7 +64,7 @@ in
         User = cfg.user;
         Group = "duplicati";
         StateDirectory = "duplicati";
-        ExecStart = "${pkgs.duplicati}/bin/duplicati-server --webservice-interface=${cfg.interface} --webservice-port=${toString cfg.port} --server-datafolder=/var/lib/duplicati";
+        ExecStart = "${pkgs.duplicati}/bin/duplicati-server --webservice-interface=${cfg.interface} --webservice-port=${toString cfg.port} --server-datafolder=/var/lib/duplicati --parameters-file=${parametersFile}";
         Restart = "on-failure";
       };
     };
@@ -66,4 +81,3 @@ in
 
   };
 }
-
