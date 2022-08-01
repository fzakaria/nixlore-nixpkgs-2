From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add options for access.conf (pam_access)
Date: Mon, 01 Aug 2022 11:21:57 +0000
Message-ID: <184551.patch.0f4e7953ae04@nixpkgs.nixlore.dev>
In-Reply-To: <184551@nixpkgs.nixlore.dev>
References: <184551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184551/commits/0f4e7953ae04afc36fcae3ae5d4faa1a35faeb08
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 273bc796341c..0c81e08f1ba3 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -469,6 +469,9 @@ let
           ''
             # Account management.
           '' +
+          optionalString config.security.pam.access.enable ''
+            account required pam_access.so accessfile=${accessConf}
+          '' +
           optionalString use_ldap ''
             account sufficient ${pam_ldap}/lib/security/pam_ldap.so
           '' +
@@ -779,6 +782,8 @@ let
          then pkgs.writeText "motd" config.users.motd
          else config.users.motdFile;
 
+  accessConf = pkgs.writeText "access.conf" config.security.pam.access.accessConf;
+
   makePAMService = name: service:
     { name = "pam.d/${name}";
       value.source = pkgs.writeText "${name}.pam" service.text;
@@ -1194,6 +1199,25 @@ in
       adjust this PAM service.
     '');
 
+    security.pam.access = {
+      enable = mkEnableOption (lib.mdDoc ''
+        Enables the `pam_access` module, for logdaemon-style login access control.
+
+        If set, the access control table in `accessConf` is
+        consulted when allowing or disallowing specific users or groups to
+        log in from specific hosts or terminals.
+
+        See {manpage}`access.conf(5)`.
+      '');
+      accessConf = mkOption {
+        type = types.lines;
+        description = lib.mdDoc ''
+          The contents of `/etc/security/access.conf`.
+          See {manpage}`access.conf(5)`.
+        '';
+      };
+    };
+
     users.motd = mkOption {
       default = null;
       example = "Today is Sweetmorn, the 4th day of The Aftermath in the YOLD 3178.";
