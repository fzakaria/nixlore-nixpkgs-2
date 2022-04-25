From: =?utf-8?q?=E2=80=8BSnuggle?= <^-^@Snugg.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/pam: Add u2f 'prompt' option
Date: Mon, 25 Apr 2022 14:15:15 +0000
Message-ID: <170260.patch.20e80cb90c15@nixpkgs.nixlore.dev>
In-Reply-To: <170260@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260/commits/20e80cb90c152d107a3660bf2f6f1b99ea38a316
X-GitHub-Login: Snuggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing 'prompt' option to PAM, see: https://developers.yubico.com/pam-u2f/
---
 nixos/modules/security/pam.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 530304b497ae..b7c8afa83560 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -483,7 +483,7 @@ let
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') +
           (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
+            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString (u2f.prompt != null) "prompt=[${u2f.prompt}]"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
           '') +
           optionalString cfg.usbAuth ''
             auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
@@ -928,6 +928,14 @@ in
           Recommended if your device doesn’t have a tactile trigger.
         '';
       };
+      
+      prompt = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        description = ''
+            Set individual prompt message for interactive mode. By setting this option, you can override the message shown by the <literal>cue</literal> option.
+        '';
+      };
 
       cue = mkOption {
         default = false;
