From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: fprintd settings
Date: Wed, 22 Feb 2023 18:12:59 +0000
Message-ID: <217726.patch.fcb86f699359@nixpkgs.nixlore.dev>
In-Reply-To: <217726@nixpkgs.nixlore.dev>
References: <217726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217726/commits/fcb86f699359c96199953dd600870fd3491e368d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 41 +++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 61b39cb8e2cf..ce026e342ffc 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -938,12 +938,21 @@ let
                     ];
                   }
                 )
-                {
-                  name = "fprintd";
-                  enable = cfg.fprintAuth;
-                  control = "sufficient";
-                  modulePath = "${config.services.fprintd.package}/lib/security/pam_fprintd.so";
-                }
+                (
+                  let
+                    fprint = config.security.pam.fprint;
+                  in
+                  {
+                    name = "fprintd";
+                    enable = cfg.fprintAuth;
+                    control = "sufficient";
+                    modulePath = "${config.services.fprintd.package}/lib/security/pam_fprintd.so";
+                    settings = {
+                      inherit (fprint) timeout;
+                      max-tries = fprint.maxTries;
+                    };
+                  }
+                )
               ]
               ++
                 # Modules in this block require having the password set in PAM_AUTHTOK.
@@ -1803,6 +1812,26 @@ in
       };
     };
 
+    security.pam.fprint = {
+      maxTries = lib.mkOption {
+        default = 3;
+        type = lib.types.int;
+        description = ''
+          The number of attempts at fingerprint authentication to try
+          before returning an authentication failure. The minimum number
+          of tries is 1.
+        '';
+      };
+      timeout = lib.mkOption {
+        default = 30;
+        type = lib.types.int;
+        description = ''
+          The amount of time (in seconds) before returning an authentication
+          failure, with 10 seconds being the minimum.
+        '';
+      };
+    };
+
     security.pam.krb5 = {
       enable = lib.mkOption {
         default = config.security.krb5.enable;
