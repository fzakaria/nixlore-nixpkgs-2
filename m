From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/gitea: simplify code
Date: Fri, 24 Feb 2023 13:09:57 +0000
Message-ID: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/f39ed76034fc13972bc2ce253791c1db4c8e82dd
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index e1493eb5bc26..a2a8dacafad3 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -674,16 +674,16 @@ in
 
     services.gitea.settings =
       let
-        captchaPrefix = lib.optionalString cfg.captcha.enable (
-          {
-            image = "IMAGE";
-            recaptcha = "RECAPTCHA";
-            hcaptcha = "HCAPTCHA";
-            mcaptcha = "MCAPTCHA";
-            cfturnstile = "CF_TURNSTILE";
-          }
-          ."${cfg.captcha.type}"
-        );
+        captchaPrefix =
+          lib.optionalString cfg.captcha.enable
+            {
+              image = "IMAGE";
+              recaptcha = "RECAPTCHA";
+              hcaptcha = "HCAPTCHA";
+              mcaptcha = "MCAPTCHA";
+              cfturnstile = "CF_TURNSTILE";
+            }
+            ."${cfg.captcha.type}";
       in
       {
         camo = lib.mkIf (cfg.camoHmacKeyFile != null) {
