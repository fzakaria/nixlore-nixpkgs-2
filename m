From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vsftpd: Adding better userListFile handling to prevent unintended overrides
Date: Sun, 31 Jan 2021 11:29:05 +0000
Message-ID: <111441.patch.74e1ba300468@nixpkgs.nixlore.dev>
In-Reply-To: <111441@nixpkgs.nixlore.dev>
References: <111441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111441/commits/74e1ba30046851a6164531000e562fea6fceb8a0
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/vsftpd.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index 5bb900870087..e17f29825cae 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -158,9 +158,8 @@ in
       };
 
       userlistFile = mkOption {
-        type = types.path;
-        default = pkgs.writeText "userlist" (concatMapStrings (x: "${x}\n") cfg.userlist);
-        defaultText = literalExpression ''pkgs.writeText "userlist" (concatMapStrings (x: "''${x}\n") cfg.userlist)'';
+        type = types.nullOr types.path;
+        default = null;
         description = ''
           Newline separated list of names to be allowed/denied if <option>userlistEnable</option>
           is <literal>true</literal>. Meaning see <option>userlistDeny</option>.
@@ -279,7 +278,12 @@ in
         assertion = (cfg.enableVirtualUsers -> cfg.userDbPath != null)
                  && (cfg.enableVirtualUsers -> cfg.localUsers != null);
         message = "vsftpd: If enableVirtualUsers is true, you need to setup both the userDbPath and localUsers options.";
-      }];
+      }
+      {
+        assertion = (cfg.userListFile != null ) &&  (cfg.userlist != []);
+        message = "vsftpd: You can only use userListFile or userlist not both";
+      }
+    ];
 
     users.users = {
       "vsftpd" = {
@@ -304,7 +308,10 @@ in
 
     # If you really have to access root via FTP use mkOverride or userlistDeny
     # = false and whitelist root
-    services.vsftpd.userlist = if cfg.userlistDeny then ["root"] else [];
+    services.vsftpd = {
+      userlist = if cfg.userlistDeny then ["root"] else [];
+      userlistFile = lib.mkIf (cfg.userlist != []) (pkgs.writeText "userlist" (concatMapStrings (x: "${x}\n") cfg.userlist));
+    };
 
     systemd = {
       tmpfiles.rules = optional cfg.anonymousUser
