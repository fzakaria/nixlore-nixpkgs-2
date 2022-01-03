From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: Allow bypassing the at-least-one-privileged-user check
Date: Mon, 03 Jan 2022 01:40:55 +0000
Message-ID: <153291.patch.4417194a697e@nixpkgs.nixlore.dev>
In-Reply-To: <153291@nixpkgs.nixlore.dev>
References: <153291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153291/commits/4417194a697e2fe6ebd798e303132d8d5c603050
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix     | 29 +++++++++++++++--------
 nixos/modules/security/google_oslogin.nix |  2 ++
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a34d28143418..8552d691b2f3 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -473,6 +473,19 @@ in {
       '';
     };
 
+    users.requirePrivilegedUser = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Require that at least one privileged user has a password or an SSH
+        authorized key.  This guards against accidentally creating a
+        configuration that locks the user out of the system.
+        Privileged accounts are root and users in the wheel group.
+
+        By default, this check is performed only when mutableUsers = false.
+      '';
+    };
+
     users.enforceIdUniqueness = mkOption {
       type = types.bool;
       default = true;
@@ -520,6 +533,8 @@ in {
 
   config = {
 
+    users.requirePrivilegedUser = mkDefault (!cfg.mutableUsers);
+
     users.users = {
       root = {
         uid = ids.uids.root;
@@ -598,12 +613,7 @@ in {
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
         message = "UIDs and GIDs must be unique!";
       }
-      { # If mutableUsers is false, to prevent users creating a
-        # configuration that locks them out of the system, ensure that
-        # there is at least one "privileged" account that has a
-        # password or an SSH authorized key. Privileged accounts are
-        # root and users in the wheel group.
-        assertion = !cfg.mutableUsers ->
+      { assertion = cfg.requirePrivilegedUser ->
           any id ((mapAttrsToList (_: cfg:
             (cfg.name == "root"
              || cfg.group == "wheel"
@@ -614,12 +624,11 @@ in {
              || cfg.passwordFile != null
              || cfg.openssh.authorizedKeys.keys != []
              || cfg.openssh.authorizedKeys.keyFiles != [])
-          ) cfg.users) ++ [
-            config.security.googleOsLogin.enable
-          ]);
+          ) cfg.users));
         message = ''
           Neither the root account nor any wheel user has a password or SSH authorized key.
-          You must set one to prevent being locked out of your system.'';
+          Set one to prevent being locked out of your system.
+          (Or, set users.requirePrivilegedUser = false if you really intend to create an inaccessible system.'';
       }
     ] ++ flatten (flip mapAttrsToList cfg.users (name: user:
       [
diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
index c2889a0f0d1d..21dc4ccf56f4 100644
--- a/nixos/modules/security/google_oslogin.nix
+++ b/nixos/modules/security/google_oslogin.nix
@@ -63,6 +63,8 @@ in
     };
     services.openssh.authorizedKeysCommand = "/etc/ssh/authorized_keys_command_google_oslogin %u";
     services.openssh.authorizedKeysCommandUser = "nobody";
+
+    users.requirePrivilegedUser = false;
   };
 
 }
