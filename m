From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Tue, 06 Dec 2022 09:23:40 +0000
Message-ID: <109457.c1339020749@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1339020749
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft patch:
```diff
diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index b004072813b..8d7f87d3875 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -125,7 +125,7 @@ with lib;
     system.nssDatabases = {
       passwd = mkBefore [ "files" ];
       group = mkBefore [ "files" ];
-      shadow = mkBefore [ "files" ];
+      shadow = mkBefore (if config.security.tcb.enable then [ "tcb" ] else [ "files" ]);
       hosts = mkMerge [
         (mkOrder 998 [ "files" ])
         (mkOrder 1499 [ "dns" ])
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index af7fd4f712c..fd35a8350ae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -280,6 +280,7 @@
   ./security/rtkit.nix
   ./security/sudo.nix
   ./security/systemd-confinement.nix
+  ./security/tcb.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
   ./services/admin/meshcentral.nix
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index fab809f279a..bed7f286bdc 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -40,7 +40,10 @@ let
       # users to change their account GECOS information.
       # This should be made configurable.
       #CHFN_RESTRICT frwh
-
+    '' + optionalString config.security.tcb.enable ''
+      USE_TCB yes
+      TCB_AUTH_GROUP yes
+      TCB_SYMLINKS NO
     '';

   mkSetuidRoot = source:
@@ -50,6 +53,13 @@ let
       inherit source;
     };

+  mkSetuidShadow = source:
+    { setgid = true;
+      owner = "root";
+      group = "shadow";
+      inherit source;
+    };
+
 in

 {
@@ -123,7 +133,10 @@ in
       newgidmap = mkSetuidRoot "${pkgs.shadow.out}/bin/newgidmap";
     } // lib.optionalAttrs config.users.mutableUsers {
       chsh   = mkSetuidRoot "${pkgs.shadow.out}/bin/chsh";
+    } // lib.optionalAttrs (config.users.mutableUsers && (!config.security.tcb.enable)) {
       passwd = mkSetuidRoot "${pkgs.shadow.out}/bin/passwd";
+    } // lib.optionalAttrs (config.users.mutableUsers && config.security.tcb.enable) {
+      passwd = mkSetuidShadow "${pkgs.shadow.out}/bin/passwd";
     };
   };
 }
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 273bc796341..2d0efe689ce 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -491,8 +491,15 @@ let
           # The required pam_unix.so module has to come after all the sufficient modules
           # because otherwise, the account lookup will fail if the user does not exist
           # locally, for example with MySQL- or LDAP-auth.
+          optionalString (!config.security.tcb.enable)
           ''
             account required pam_unix.so
+          '' +
+          optionalString config.security.tcb.enable
+          ''
+            account required ${pkgs.tcb}/lib/security/pam_tcb.so shadow fork helper=/run/wrappers/bin/tcb_chkpwd audit debug
+          '' +
+          ''

             # Authentication management.
           '' +
@@ -584,9 +591,12 @@ let
                 auth required ${pkgs.duo-unix}/lib/security/pam_duo.so
               ''
             )) +
-          optionalString cfg.unixAuth ''
+          optionalString (cfg.unixAuth && (!config.security.tcb.enable)) ''
             auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
           '' +
+          optionalString (cfg.unixAuth && config.security.tcb.enable) ''
+            auth sufficient ${pkgs.tcb}/lib/security/pam_tcb.so nullok shadow fork helper=/run/wrappers/bin/tcb_chkpwd audit debug
+          '' +
           optionalString cfg.otpwAuth ''
             auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
           '' +
@@ -605,8 +615,15 @@ let
             auth required pam_deny.so

             # Password management.
+          '' +
+          optionalString (!config.security.tcb.enable)
+          ''
             password sufficient pam_unix.so nullok sha512
           '' +
+          optionalString config.security.tcb.enable
+          ''
+            password sufficient ${pkgs.tcb}/lib/security/pam_tcb.so shadow fork nullok write_to=tcb helper=/run/wrappers/bin/tcb_chkpwd audit debug
+          '' +
           optionalString config.security.pam.enableEcryptfs ''
             password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
           '' +
@@ -638,9 +655,14 @@ let
           optionalString cfg.setEnvironment ''
             session required pam_env.so conffile=/etc/pam/environment readenv=0
           '' +
+          optionalString (!config.security.tcb.enable)
           ''
             session required pam_unix.so
           '' +
+          optionalString config.security.tcb.enable
+          ''
+            session required ${pkgs.tcb}/lib/security/pam_tcb.so helper=/run/wrappers/bin/tcb_chkpwd audit debug
+          '' +
           optionalString cfg.setLoginUid ''
             session ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so
           '' +
@@ -1236,7 +1258,7 @@ in

     boot.supportedFilesystems = optionals config.security.pam.enableEcryptfs [ "ecryptfs" ];

-    security.wrappers = {
+    security.wrappers = mkIf (!config.security.tcb.enable) {
       unix_chkpwd = {
         setuid = true;
         owner = "root";
diff --git a/nixos/modules/security/tcb.nix b/nixos/modules/security/tcb.nix
new file mode 100644
index 00000000000..1c1b550f417
--- /dev/null
+++ b/nixos/modules/security/tcb.nix
@@ -0,0 +1,26 @@
+{ lib, config, pkgs, ... }:
+let
+  cfg = config.security.tcb;
+
+in {
+  meta = {
+    maintainers = [ lib.maintainers.izorkin ];
+  };
+
+  options.security.tcb = {
+    enable = lib.mkEnableOption (lib.mdDoc "Alternative shadow scheme");
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.tcb.bin pkgs.tcb.out ];
+
+    security.wrappers = {
+      tcb_chkpwd = {
+        setgid = true;
+        owner = "root";
+        group = "shadow";
+        source = "${pkgs.tcb}/libexec/chkpwd/tcb_chkpwd";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/shadow.nix b/nixos/tests/shadow.nix
index baa2e5945c0..eae52fb9646 100644
--- a/nixos/tests/shadow.nix
+++ b/nixos/tests/shadow.nix
@@ -12,6 +12,8 @@ in import ./make-test-python.nix ({ pkgs, ... }: {
   nodes.shadow = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.shadow ];

+    security.tcb.enable = true;
+
     users = {
       mutableUsers = true;
       users.emma = {
@@ -45,6 +47,7 @@ in import ./make-test-python.nix ({ pkgs, ... }: {
   testScript = ''
     shadow.wait_for_unit("multi-user.target")
     shadow.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
+    shadow.wait_until_succeeds("tcb_convert")

     with subtest("Normal login"):
         shadow.send_key("alt-f2")
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 61d70ccc19b..102460cf6f9 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -579,6 +579,9 @@ in {
       render.gid = ids.gids.render;
       sgx.gid = ids.gids.sgx;
       shadow.gid = ids.gids.shadow;
+      auth.gid = ids.gids.auth;
+      chkpwd.gid = ids.gids.chkpwd;
+      sys.gid = ids.gids.sys;
     };

     system.activationScripts.users = {
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 17ea04cb4ec..08aeca76734 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,6 +356,9 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      # auth = 327; # unused
+      # chkpwd = 328; # unused
+      # sys = 329; # unused

       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!

@@ -666,6 +669,9 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      auth = 327;
+      chkpwd = 328;
+      sys = 329;

       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
```
And in `shadow` package, need to activate parameter `--enable-tcb`.
