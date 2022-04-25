From: "Snuggle" <^-^@snugg.ie>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_=E2=9C=A8_Add_=E2=80=98cue-prompt=E2=80=99_option_a?= =?utf-8?q?s_well!?=
Date: Mon, 25 Apr 2022 14:15:19 +0000
Message-ID: <170260.patch.6a2f63cfd76f@nixpkgs.nixlore.dev>
In-Reply-To: <170260@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260/commits/6a2f63cfd76fbae5928d755ccded1183b69e00a0
X-GitHub-Login: Snuggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 11c79d691997..d9585f5c09d4 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -483,7 +483,7 @@ let
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') +
           (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString (u2f.prompt != null) "[prompt=${u2f.prompt}]"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
+            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString (u2f.prompt != null) "[prompt=${u2f.prompt}]"} ${optionalString (u2f.cue-prompt != null) "[prompt=${u2f.cue-prompt}]"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
           '') +
           optionalString cfg.usbAuth ''
             auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
@@ -937,6 +937,14 @@ in
         '';
       };
 
+      cue-prompt = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        description = ''
+            Set individual prompt message for cue mode. By setting this option, you can set a message to be shown shown by the <literal>cue</literal> option. Note: Requires <literal>cue</literal> to be set to <literal>true</literal>.
+        '';
+      };
+
       cue = mkOption {
         default = false;
         type = types.bool;
