From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Sun, 01 Jan 2023 11:06:31 +0000
Message-ID: <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
In-Reply-To: <208603@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603/commits/5d7cd2ddb06a716b00bc72e6fe7b7a0df94c50fa
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix                    | 15 ++++++++++++++-
 .../modules/services/x11/display-managers/gdm.nix |  2 +-
 .../services/x11/display-managers/lightdm.nix     |  2 +-
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 273bc796341c..82310254cecd 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -605,7 +605,7 @@ let
             auth required pam_deny.so
 
             # Password management.
-            password sufficient pam_unix.so nullok sha512
+            password sufficient pam_unix.so nullok ${config.security.pam.unixAuthArgs}
           '' +
           optionalString config.security.pam.enableEcryptfs ''
             password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
@@ -1184,6 +1184,19 @@ in
       };
     };
 
+    security.pam.unixAuthArgs = mkOption {
+      default = "sha512";
+      type = types.str;
+      description = lib.mdDoc ''
+        Arguments to the pam_unix module.
+
+        Consider switching to "yescrypt rounds=10" for
+        better resistance against brute force, especially if
+        your login password is used as a key for encrypted
+        filesystems (such as ecryptfs, fscrypt, or pam_mount)
+      '';
+    };
+
     security.pam.enableEcryptfs = mkEnableOption (lib.mdDoc "eCryptfs PAM module (mounting ecryptfs home directory on login)");
     security.pam.enableFscrypt = mkEnableOption (lib.mdDoc ''
       Enables fscrypt to automatically unlock directories with the user's login password.
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 1c3881bef2de..b91c1906003b 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -323,7 +323,7 @@ in
 
         account   sufficient    pam_unix.so
 
-        password  requisite     pam_unix.so nullok sha512
+        password  requisite     pam_unix.so nullok ${config.security.pam.unixAuthArgs}
 
         session   optional      pam_keyinit.so revoke
         session   include       login
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index f74e8efb8f64..e919f146dad0 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -302,7 +302,7 @@ in
 
         account   sufficient    pam_unix.so
 
-        password  requisite     pam_unix.so nullok sha512
+        password  requisite     pam_unix.so nullok ${config.security.pam.unixAuthArgs}
 
         session   optional      pam_keyinit.so revoke
         session   include       login
