From: "Benedikt Tissot" <benedikt.tissot@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tt-rss: option to add email password as file
Date: Wed, 06 Apr 2022 20:22:56 +0000
Message-ID: <167580.patch.190e78d8fec7@nixpkgs.nixlore.dev>
In-Reply-To: <167580@nixpkgs.nixlore.dev>
References: <167580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167580/commits/190e78d8fec76ff24e552464705724b7c02680cd
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 9aa38ab25c9a..6fdb6a125412 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -24,6 +24,14 @@ let
       else
         null
       ;
+    emailPassword =
+      if (cfg.email.password != null) then
+        "'${(escape ["'" "\\"] cfg.email.password)}'"
+      else if (cfg.email.passwordFile != null) then
+        "file_get_contents('${cfg.email.passwordFile}')"
+      else
+        null
+      ;
   in pkgs.writeText "config.php" ''
     <?php
       putenv('TTRSS_PHP_EXECUTABLE=${pkgs.php}/bin/php');
@@ -87,7 +95,7 @@ let
 
       putenv('TTRSS_SMTP_SERVER=${cfg.email.server}');
       putenv('TTRSS_SMTP_LOGIN=${cfg.email.login}');
-      putenv('TTRSS_SMTP_PASSWORD=${escape ["'" "\\"] cfg.email.password}');
+      putenv('TTRSS_SMTP_PASSWORD=' ${optionalString (emailPassword != null) ". ${emailPassword}"});
       putenv('TTRSS_SMTP_SECURE=${cfg.email.security}');
 
       putenv('TTRSS_SMTP_FROM_NAME=${escape ["'" "\\"] cfg.email.fromName}');
@@ -334,8 +342,16 @@ let
         };
 
         password = mkOption {
-          type = types.str;
-          default = "";
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            SMTP authentication password used when sending outgoing mail.
+          '';
+        };
+
+        passwordFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
           description = ''
             SMTP authentication password used when sending outgoing mail.
           '';
