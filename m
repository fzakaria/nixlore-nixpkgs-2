From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/nextcloud: Rename option from code-review feedback
Date: Mon, 02 May 2022 09:44:35 +0000
Message-ID: <171220.patch.fd8db31762fe@nixpkgs.nixlore.dev>
In-Reply-To: <171220@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220/commits/fd8db31762fe000c27a506ad34f78808ec058750
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename "twofactorEnforced.enabled" to "twofactorEnforcement.enable"
---
 nixos/modules/services/web-apps/nextcloud.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 65f3baf3e2e4..7d875b1b7759 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -399,10 +399,10 @@ in {
         '';
       };
 
-      twofactorEnforced = let
+      twofactorEnforcement = let
         twoFactorAuthUpstreamManualUrl = "https://docs.nextcloud.com/server/latest/admin_manual/configuration_user/two_factor-auth.html";
       in {
-        enabled = mkOption {
+        enable = mkOption {
           default = null;
           type = types.nullOr types.bool;
           example = true;
@@ -942,9 +942,9 @@ in {
               'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
               ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
               ${optionalString (c.defaultLocale != null) "'default_locale' => '${c.defaultLocale}',"}
-              ${optionalString (c.twofactorEnforced.enabled != null) "'twofactor_enforced' => '${lib.boolToString c.twofactorEnforced.enabled}',"}
-              ${optionalString (c.twofactorEnforced.groups != null) "'twofactor_enforced_groups' => ${writePhpArrary c.twofactorEnforced.groups},"}
-              ${optionalString (c.twofactorEnforced.excludedGroups != null) "'twofactor_enforced_excluded_groups' => ${writePhpArrary c.twofactorEnforced.excludedGroups},"}
+              ${optionalString (c.twofactorEnforcement.enable != null) "'twofactor_enforced' => '${lib.boolToString c.twofactorEnforcement.enable}',"}
+              ${optionalString (c.twofactorEnforcement.groups != null) "'twofactor_enforced_groups' => ${writePhpArrary c.twofactorEnforcement.groups},"}
+              ${optionalString (c.twofactorEnforcement.excludedGroups != null) "'twofactor_enforced_excluded_groups' => ${writePhpArrary c.twofactorEnforcement.excludedGroups},"}
               ${optionalString (c.mail.mode != null) "'mail_smtpmode' => '${c.mail.mode}',"}
               ${optionalString (c.mail.host != null) "'mail_smtphost' => '${c.mail.host}',"}
               ${optionalString (c.mail.port != null) "'mail_smtpport' => '${toString c.mail.port}',"}
