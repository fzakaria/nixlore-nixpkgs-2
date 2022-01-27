From: "mainrs" <5113257+mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: add cue prompt support to pam-u2f
Date: Thu, 27 Jan 2022 20:31:09 +0000
Message-ID: <157047.patch.633a23740846@nixpkgs.nixlore.dev>
In-Reply-To: <157047@nixpkgs.nixlore.dev>
References: <157047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157047/commits/633a23740846a33830bf83db787812e7959f13bd
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 964cfe7040c1..f8a01a58e523 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -470,7 +470,7 @@ let
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') +
           (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
+            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.cue && u2f.cuePrompt != null) "[cue_prompt=${u2f.cuePrompt}]"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
           '') +
           optionalString cfg.usbAuth ''
             auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
@@ -924,6 +924,16 @@ in
           module and reminder message will be displayed.
         '';
       };
+
+      cuePrompt = mkOption {
+        type = types.nullOr types.str;
+        description = ''
+          By default <literal>pam-u2f</literal> module does display
+          `Please touch the device.` as a cue prompt.
+
+          Using this option you can change the prompt text.
+        '';
+      };
     };
 
     security.pam.yubico = {
