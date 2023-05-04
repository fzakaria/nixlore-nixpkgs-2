From: "Brent George" <me@brentdgeorge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/pam: fingerprint order test
Date: Thu, 04 May 2023 04:09:51 +0000
Message-ID: <229803.patch.c42627e7fb5f@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803/commits/c42627e7fb5f5cc9a669290d921b8c5926bfb03e
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix           | 17 +++++++------
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/pam/pam-fingperint-order.nix | 31 ++++++++++++++++++++++++
 nixos/tests/pam/test_fingerprint.py      | 23 ++++++++++++++++++
 pkgs/os-specific/linux/pam/default.nix   |  2 +-
 5 files changed, 66 insertions(+), 8 deletions(-)
 create mode 100644 nixos/tests/pam/pam-fingperint-order.nix
 create mode 100644 nixos/tests/pam/test_fingerprint.py

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 7dd514c9c66c..597afed90593 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -167,10 +167,10 @@ let
         type = types.bool;
         description = lib.mdDoc ''
           If true, prompt for a password before reading a fingerprint.
-          If `allowNullPassword` is also set to true, then if an 
-          empty password is entered, pam will proceed to 
+          If `allowNullPassword` is also set to true, then if an
+          empty password is entered, pam will proceed to
           fingerprint authentication. These two options combined
-          allows use of a password if you cannot `Ctrl+C` 
+          allows use of a password if you cannot `Ctrl+C`
           fingerprint authentication (due to the
           lack of a shell).
         '';
@@ -560,7 +560,7 @@ let
             auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
           '') +
           (optionalString (cfg.fprintAuth && !cfg.fprintAuthAfterPassword) ''
-            auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
+            auth sufficient ${fprintd}/lib/security/pam_fprintd.so
           '') +
           # Modules in this block require having the password set in PAM_AUTHTOK.
           # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
@@ -626,7 +626,7 @@ let
             auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
           '' +
           optionalString (cfg.fprintAuth && cfg.fprintAuthAfterPassword) ''
-            auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
+            auth sufficient ${fprintd}/lib/security/pam_fprintd.so
           '' +
           optionalString cfg.otpwAuth ''
             auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
@@ -773,7 +773,7 @@ let
   };
 
 
-  inherit (pkgs) pam_krb5 pam_ccreds;
+  inherit (pkgs) pam_krb5 pam_ccreds fprintd;
 
   use_ldap = (config.users.ldap.enable && config.users.ldap.loginPam);
   pam_ldap = if config.users.ldap.daemon.enable then pkgs.nss_pam_ldapd else pkgs.pam_ldap;
@@ -1317,6 +1317,9 @@ in
       ++ optional config.users.ldap.enable pam_ldap
       ++ optional config.services.sssd.enable pkgs.sssd
       ++ optionals config.security.pam.krb5.enable [pam_krb5 pam_ccreds]
+      ++ optionals
+        (builtins.any (service: service.fprintAuth == true)
+          (builtins.attrValues config.security.pam.services)) [ fprintd ]
       ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ optionals config.security.pam.oath.enable [ pkgs.oath-toolkit ]
       ++ optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
@@ -1400,7 +1403,7 @@ in
         mr ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so,
       '' +
       optionalString (isEnabled (cfg: cfg.fprintAuth)) ''
-        mr ${pkgs.fprintd}/lib/security/pam_fprintd.so,
+        mr ${fprintd}/lib/security/pam_fprintd.so,
       '' +
       optionalString (isEnabled (cfg: cfg.u2fAuth)) ''
         mr ${pkgs.pam_u2f}/lib/security/pam_u2f.so,
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 982f4315ca32..b2e4d50da342 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -563,6 +563,7 @@ in {
   pacemaker = handleTest ./pacemaker.nix {};
   packagekit = handleTest ./packagekit.nix {};
   pam-file-contents = handleTest ./pam/pam-file-contents.nix {};
+  pam-fingerprint-order = handleTest ./pam/pam-fingperint-order.nix {};
   pam-oath-login = handleTest ./pam/pam-oath-login.nix {};
   pam-u2f = handleTest ./pam/pam-u2f.nix {};
   pam-ussh = handleTest ./pam/pam-ussh.nix {};
diff --git a/nixos/tests/pam/pam-fingperint-order.nix b/nixos/tests/pam/pam-fingperint-order.nix
new file mode 100644
index 000000000000..f1297bff5dd2
--- /dev/null
+++ b/nixos/tests/pam/pam-fingperint-order.nix
@@ -0,0 +1,31 @@
+let
+  name = "pam";
+in
+import ../make-test-python.nix ({ pkgs, ... }: {
+  name = "pam-fingerprint-order";
+
+  nodes.machine = { ... }: {
+    imports = [ ../../modules/profiles/minimal.nix ];
+
+    security = {
+      pam.services = {
+        login = {
+          fprintAuth = true;
+          fprintAuthAfterPassword = true;
+          allowNullPassword = true;
+        };
+      };
+    };
+
+    users = {
+      mutableUsers = false;
+      users = {
+        user = {
+          isNormalUser = true;
+        };
+      };
+    };
+  };
+
+  testScript = builtins.readFile ./test_fingerprint.py;
+})
diff --git a/nixos/tests/pam/test_fingerprint.py b/nixos/tests/pam/test_fingerprint.py
new file mode 100644
index 000000000000..9985b7d6db41
--- /dev/null
+++ b/nixos/tests/pam/test_fingerprint.py
@@ -0,0 +1,23 @@
+import re
+
+actual_lines = machine.succeed("cat /etc/pam.d/login").splitlines()
+
+normal_password_line_number = actual_lines.index(
+    "auth sufficient pam_unix.so nullok  likeauth try_first_pass"
+)
+
+fingerprint_path = r"^auth sufficient /nix/store/[a-zA-Z0-9]{32}-[a-zA-Z0-9\-/._]+/lib/security/pam_fprintd.so$"
+matching_indices = [
+    i for i, line in enumerate(actual_lines) if re.match(fingerprint_path, line)
+]
+
+with subtest("Fingerprint auth is included"):
+    assert len(matching_indices) > 0
+
+with subtest(
+    "Fingerprint auth is not included more than once, even when shuffling the order"
+):
+    assert len(matching_indices) <= 1
+
+with subtest("Password auth is before fingerprint auth"):
+    assert normal_password_line_number < matching_indices[0]
diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index 10bda6776cfc..ce3bd2840397 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   doCheck = false; # fails
 
   passthru.tests = {
-    inherit (nixosTests) pam-file-contents pam-oath-login pam-u2f pam-zfs-key shadow sssd-ldap;
+    inherit (nixosTests) pam-file-contents pam-fingerprint-order pam-oath-login pam-u2f pam-zfs-key shadow sssd-ldap;
   };
 
   meta = with lib; {
