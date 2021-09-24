From: "Max Beutelspacher" <max.beutelspacher@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add option to pass userdb to calibre server
Date: Fri, 24 Sep 2021 10:34:23 +0000
Message-ID: <139307.patch.0c45161671e0@nixpkgs.nixlore.dev>
In-Reply-To: <139307@nixpkgs.nixlore.dev>
References: <139307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139307/commits/0c45161671e0f1f08fbac5740cb5204f9ce8278f
X-GitHub-Login: DerBeutlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/calibre-server.nix  | 36 +++++++++++++------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
index 2467d34b524a..c84924606a7f 100644
--- a/nixos/modules/services/misc/calibre-server.nix
+++ b/nixos/modules/services/misc/calibre-server.nix
@@ -44,26 +44,42 @@ in
         default = "calibre-server";
       };
 
+      userdb = mkOption {
+        description = ''
+          The path to the user database.
+                      If null, run without authentification.
+                      Database must be created by hand using calibre-server --userdb PATH --manage-users.'';
+        type = types.path;
+        default = null;
+      };
+
     };
   };
 
-
   ###### implementation
 
   config = mkIf cfg.enable {
 
     systemd.services.calibre-server = {
-        description = "Calibre Server";
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          User = cfg.user;
-          Restart = "always";
-          ExecStart = "${pkgs.calibre}/bin/calibre-server ${lib.concatStringsSep " " cfg.libraries}";
-        };
-
+      description = "Calibre Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = cfg.user;
+        Restart = "always";
+        ExecStart = ''
+          ${pkgs.calibre}/bin/calibre-server
+                  ${
+                    if cfg.userdb == null then
+                      ""
+                    else
+                      "--enable-auth --userdb " + cfg.userdb
+                  }
+          ${lib.concatStringsSep " " cfg.libraries} '';
       };
 
+    };
+
     environment.systemPackages = [ pkgs.calibre ];
 
     users.users = optionalAttrs (cfg.user == "calibre-server") {
