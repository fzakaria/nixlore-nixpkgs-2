From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nextcloud: Remove obsolete warnings
Date: Mon, 02 May 2022 09:44:37 +0000
Message-ID: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
In-Reply-To: <171220@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220/commits/f7927f8ddb23771e34128ff99b034995f8870cd4
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the warning in defaultPhoneRegion and defaultLocale about the options
only existing since Nextcloud 21, since Nextcloud 22 is now the earliest version
available in nixpkgs.
---
 nixos/modules/services/web-apps/nextcloud.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index aec66acede1b..606535817f3e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -368,11 +368,6 @@ in {
         type = types.nullOr types.str;
         example = "DE";
         description = ''
-          <warning>
-           <para>This option exists since Nextcloud 21! If older versions are used,
-            this will throw an eval-error!</para>
-          </warning>
-
           <link xlink:href="https://www.iso.org/iso-3166-country-codes.html">ISO 3611-1</link>
           country codes for automatic phone-number detection without a country code.
 
@@ -386,11 +381,6 @@ in {
         type = types.nullOr types.str;
         example = "de_CH";
         description = ''
-          <warning>
-           <para>This option exists since Nextcloud 21! If older versions are used,
-            this will throw an eval-error!</para>
-          </warning>
-
           Default locale to use when Nextcloud fails to detect the user's
           locale.
 
