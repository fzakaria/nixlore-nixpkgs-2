From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/nextcloud: better json typechecking
Date: Tue, 30 Mar 2021 18:27:58 +0000
Message-ID: <118093.patch.83a669a0bef4@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/83a669a0bef463b3202a544b33efc9109605ce83
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this now uses the pkgs.formats.json instead of the builtin function to
serialise json, which comes with a type signature that we can pass to mkOptions
---
 nixos/modules/services/web-apps/nextcloud.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index e91ea833e097..de15b2e4dd79 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -6,6 +6,8 @@ let
   cfg = config.services.nextcloud;
   fpm = config.services.phpfpm.pools.nextcloud;
 
+  jsonFormat = pkgs.formats.json {};
+
   phpPackage = pkgs.php74.buildEnv {
     extensions = { enabled, all }:
       (with all;
@@ -369,7 +371,7 @@ in {
     };
 
     extraOptions = mkOption {
-      type = with types; attrsOf anything;
+      type = jsonFormat.type;
       default = {};
       description = ''
         Extra options which should be appended to nextcloud's config.php file.
@@ -390,7 +392,8 @@ in {
       default = null;
       description = ''
         Secret options which will be appended to nextcloud's config.php file (written as JSON, in the same
-        form as the `extraOptions` option), for example '{"redis":{"password":"secret","timeout"=2}}'.
+        form as the <xref linkend="opt-services.nextcloud.extraOptions"/> option), for example
+        '{"redis":{"password":"secret","timeout"=2}}'.
       '';
     };
   };
