From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] security.pam.modules.unix: introduce a debug option to turn on debugging
Date: Sun, 29 Nov 2020 05:05:53 +0000
Message-ID: <105319.patch.070f780fff71@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/070f780fff7126b7a7c0adcb92bbe20e64d1e1e5
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/modules/unix.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam/modules/unix.nix b/nixos/modules/security/pam/modules/unix.nix
index 2c22cab953b6..a54f2a476f54 100644
--- a/nixos/modules/security/pam/modules/unix.nix
+++ b/nixos/modules/security/pam/modules/unix.nix
@@ -39,6 +39,14 @@ let
         Whether the delay after typing a wrong password should be disabled.
       '';
     };
+
+    debug = mkOption {
+      default = if global then false else cfg.debug;
+      type = types.bool;
+      description = ''
+        Whether to enable the "debug" option of the pam_unix.so module.
+      '';
+    };
   };
 
   # Modules in this block require having the password set in PAM_AUTHTOK.
@@ -69,6 +77,7 @@ in
               account.unix = {
                 control = "required";
                 path = "pam_unix.so";
+                args = optional config.modules.unix.debug "debug";
                 order = 1000;
               };
 
@@ -80,6 +89,7 @@ in
                     (optional config.modules.unix.allowNullPassword "nullok")
                     (optionalString config.modules.unix.nodelay "nodelay")
                     "likeauth"
+                    (optional config.modules.unix.debug "debug")
                   ];
                   order = 21000;
                 };
@@ -91,6 +101,7 @@ in
                     (optional config.modules.unix.nodelay "nodelay")
                     "likeauth"
                     "try_first_pass"
+                    (optional config.modules.unix.debug "debug")
                   ];
                   order = 30000;
                 };
@@ -99,7 +110,11 @@ in
               password.unix = {
                 control = "sufficient";
                 path = "pam_unix.so";
-                args = [ "nullok" "sha512" ];
+                args = flatten [
+                  "nullok"
+                  "sha512"
+                  (optional config.modules.unix.debug "debug")
+                ];
                 order = 1000;
               };
 
@@ -107,6 +122,7 @@ in
                 control = "required";
                 path = "pam_unix.so";
                 order = 1000;
+                args = optional config.modules.unix.debug "debug";
               };
             };
           })
