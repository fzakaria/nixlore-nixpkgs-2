From: "Snuggle" <^-^@snugg.ie>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/6]_=F0=9F=90=9B_Rename_parameter_name_to_cue=5Fprompt!?=
Date: Mon, 25 Apr 2022 14:15:20 +0000
Message-ID: <170260.patch.6fce6f28f022@nixpkgs.nixlore.dev>
In-Reply-To: <170260@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260/commits/6fce6f28f0228293fc86148b7013d900f38f632d
X-GitHub-Login: Snuggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index d9585f5c09d4..7ff174ef95eb 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -483,7 +483,7 @@ let
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') +
           (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString (u2f.prompt != null) "[prompt=${u2f.prompt}]"} ${optionalString (u2f.cue-prompt != null) "[prompt=${u2f.cue-prompt}]"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
+            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString (u2f.prompt != null) "[prompt=${u2f.prompt}]"} ${optionalString (u2f.cue-prompt != null) "[cue_prompt=${u2f.cue-prompt}]"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}
           '') +
           optionalString cfg.usbAuth ''
             auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
