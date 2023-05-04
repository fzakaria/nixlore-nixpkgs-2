From: "Brent George" <me@brentdgeorge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] option for inverting fingerprint and password auth in pam
Date: Thu, 04 May 2023 04:09:40 +0000
Message-ID: <229803.patch.160ab39b686e@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803/commits/160ab39b686e9269dee34287fd7afe32f2c60e21
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 6e8be412de83..1e60bc0c537b 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -162,6 +162,20 @@ let
         '';
       };
 
+      fprintAuthAfterPassword = mkOption {
+        default = false;
+        type = types.bool;
+        description = lib.mdDoc ''
+          If true, prompt for a password before reading a fingerprint.
+          If `allowNullPassword` is also set to true, then if an 
+          empty password is entered, pam will proceed to 
+          fingerprint authentication. These two options combined
+          allows use of a password if you cannot `Ctrl+C` 
+          fingerprint authentication (due to the
+          lack of a shell).
+        '';
+      };
+
       oathAuth = mkOption {
         default = config.security.pam.oath.enable;
         defaultText = literalExpression "config.security.pam.oath.enable";
@@ -536,9 +550,9 @@ let
           (let yubi = config.security.pam.yubico; in optionalString cfg.yubicoAuth ''
             auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
           '') +
-          optionalString cfg.fprintAuth ''
+          (optionalString (cfg.fprintAuth && !cfg.fprintAuthAfterPassword) ''
             auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
-          '' +
+          '') +
           # Modules in this block require having the password set in PAM_AUTHTOK.
           # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
           # after it succeeds. Certain modules need to run after pam_unix
@@ -598,6 +612,9 @@ let
           optionalString cfg.unixAuth ''
             auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
           '' +
+          (optionalString (cfg.fprintAuth && cfg.fprintAuthAfterPassword) ''
+            auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
+          '')
           optionalString cfg.otpwAuth ''
             auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
           '' +
