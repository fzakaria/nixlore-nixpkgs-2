From: "Gregory Rudolph" <rudi@nightmare.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Why is pam_unix required, even if unixAuth = false
Date: Fri, 20 Nov 2020 03:21:53 +0000
Message-ID: <104346.patch.4283a9df9d65@nixpkgs.nixlore.dev>
In-Reply-To: <104346@nixpkgs.nixlore.dev>
References: <104346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104346/commits/4283a9df9d6522d05733eb0ba98e0db7235df63e
X-GitHub-Login: Rudi9719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a517f9e51ce1..a45b8d2058c8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -372,7 +372,8 @@ let
       text = mkDefault
         (''
           # Account management.
-          account required pam_unix.so
+          ${optionalString unixAuth
+            "account required pam_unix.so"}
           ${optionalString use_ldap
               "account sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
           ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false)
@@ -424,7 +425,8 @@ let
             || cfg.googleAuthenticator.enable
             || cfg.gnupg.enable
             || cfg.duoSecurity.enable)) ''
-              auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
+              ${optionalString unixAuth
+                  "auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth"}
               ${optionalString config.security.pam.enableEcryptfs
                 "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
               ${optionalString cfg.pamMount
@@ -477,7 +479,8 @@ let
           ${optionalString cfg.setEnvironment ''
             session required pam_env.so conffile=${config.system.build.pamEnvironment} readenv=0
           ''}
-          session required pam_unix.so
+          ${optionalString unixAuth 
+            "session required pam_unix.so"}
           ${optionalString cfg.setLoginUid
               "session ${
                 if config.boot.isContainer then "optional" else "required"
