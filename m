From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/nextcloud: Expose 2FA options
Date: Mon, 02 May 2022 09:44:33 +0000
Message-ID: <171220.patch.2d963c9b2ada@nixpkgs.nixlore.dev>
In-Reply-To: <171220@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220/commits/2d963c9b2ada2d32ad8be151fa3f2b18ef7a84a8
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow setting the two-factor authentication options via nix options instead of
letting Nextcloud manage these.
---
 .../from_md/release-notes/rl-2205.section.xml |  4 +-
 .../manual/release-notes/rl-2205.section.md   |  3 +-
 nixos/modules/services/web-apps/nextcloud.nix | 59 ++++++++++++++++++-
 3 files changed, 62 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 7c99caf93912..c45c1ad84f2e 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -2349,8 +2349,8 @@
       <listitem>
         <para>
           The Nextcloud module now exposes the
-          <literal>default_locale</literal>
-          <literal>config.php</literal> setting.
+          <literal>default_locale</literal>, and two-factor
+          authentication <literal>config.php</literal> settings.
         </para>
       </listitem>
       <listitem>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index d37b250eca34..4d9d5d6d2998 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -835,7 +835,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - The Nextcloud module now supports to create a Mysql database automatically
   with `services.nextcloud.database.createLocally` enabled.
 
-- The Nextcloud module now exposes the `default_locale` `config.php` setting.
+- The Nextcloud module now exposes the `default_locale`, and two-factor
+  authentication `config.php` settings.
 
 - The `spark3` package has been updated from 3.1.2 to 3.2.1 ([#160075](https://github.com/NixOS/nixpkgs/pull/160075)):
 
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index c24efd867340..e0e52713b0af 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -268,7 +268,14 @@ in {
     };
 
 
-    config = {
+    config = let
+      uiClashWarning = ''
+        <warning>
+          <para>Setting this option will prevent changing this via the
+          Nextcloud UI, but it wil still appear editable in the UI.</para>
+        </warning>
+        '';
+    in {
       dbtype = mkOption {
         type = types.enum [ "sqlite" "pgsql" "mysql" ];
         default = "sqlite";
@@ -392,6 +399,53 @@ in {
         '';
       };
 
+      twofactorEnforced = let
+        twoFactorAuthUpstreamManualUrl = "https://docs.nextcloud.com/server/latest/admin_manual/configuration_user/two_factor-auth.html";
+      in {
+        enabled = mkOption {
+          default = null;
+          type = types.nullOr types.bool;
+          example = true;
+          description = ''
+            ${uiClashWarning}
+
+            Whether to enforce two-factor authentication.
+
+            Further details about this setting and supported locale codes can be found in the
+            <link xlink:href="${twoFactorAuthUpstreamManualUrl}">upstream documentation</link>.
+          '';
+        };
+        groups = mkOption {
+          default = null;
+          type = types.nullOr (types.listOf types.str);
+          example = [ "admin" ];
+          description = ''
+            ${uiClashWarning}
+
+            Enforce two-factor authentication for only users in these named
+            groups.  The groups must already exist in the Nextcloud database.
+
+            Further details about this setting and supported locale codes can be found in the
+            <link xlink:href="${twoFactorAuthUpstreamManualUrl}">upstream documentation</link>.
+          '';
+        };
+        excludedGroups = mkOption {
+          default = null;
+          type = types.nullOr (types.listOf types.str);
+          example = [ "guests" ];
+          description = ''
+            ${uiClashWarning}
+
+            Do <emphasis>not</emphasis> enforce two-factor authentication for
+            users in these named groups.  The groups must already exist in the
+            Nextcloud database.
+
+            Further details about this setting and supported locale codes can be found in the
+            <link xlink:href="${twoFactorAuthUpstreamManualUrl}">upstream documentation</link>.
+          '';
+        };
+      };
+
       objectstore = {
         s3 = {
           enable = mkEnableOption ''
@@ -733,6 +787,9 @@ in {
               'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
               ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
               ${optionalString (c.defaultLocale != null) "'default_locale' => '${c.defaultLocale}',"}
+              ${optionalString (c.twofactorEnforced.enabled != null) "'twofactor_enforced' => '${lib.boolToString c.twofactorEnforced.enabled}',"}
+              ${optionalString (c.twofactorEnforced.groups != null) "'twofactor_enforced_groups' => ${writePhpArrary c.twofactorEnforced.groups},"}
+              ${optionalString (c.twofactorEnforced.excludedGroups != null) "'twofactor_enforced_excluded_groups' => ${writePhpArrary c.twofactorEnforced.excludedGroups},"}
               ${optionalString (nextcloudGreaterOrEqualThan "23") "'profile.enabled' => ${boolToString cfg.globalProfiles}"}
               ${objectstoreConfig}
             ];
