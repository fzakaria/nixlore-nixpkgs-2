From: "Serhii Zhuravel" <szhuravel@oroinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: pam_u2f add user options
Date: Tue, 15 Mar 2022 18:28:53 +0000
Message-ID: <164299.patch.ee37f4dc10ca@nixpkgs.nixlore.dev>
In-Reply-To: <164299@nixpkgs.nixlore.dev>
References: <164299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164299/commits/ee37f4dc10ca8ba9fbf4ef12c43adf8042677790
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c0ef8b5f30bd..e8b1256d6a9a 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -470,7 +470,7 @@ let
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') +
           (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
+            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString (u2f.extraConfig != null) "${u2f.extraConfig}"} ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
           '') +
           optionalString cfg.usbAuth ''
             auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
@@ -912,6 +912,17 @@ in
         '';
       };
 
+      extraConfig = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        example = ''
+          userpresence=1 userverification=0 pinverification=0
+        '';
+        description = ''
+          Literal string to append to the <literal>u2fAuth</literal> line.
+        '';
+      };
+
       cue = mkOption {
         default = false;
         type = types.bool;
