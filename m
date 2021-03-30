From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] services/nextcloud: apply suggestions from PR 118093
Date: Tue, 30 Mar 2021 18:28:02 +0000
Message-ID: <118093.patch.b5af07194680@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/b5af07194680c15246b5859a6313c028fc8cdd68
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 3173c7771236..78fa7e5b9f62 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -376,7 +376,7 @@ in {
       description = ''
         Extra options which should be appended to nextcloud's config.php file.
       '';
-      example = {
+      example = literalExample '' {
         redis = {
           host = "/run/redis/redis.sock";
           port = 0;
@@ -384,7 +384,7 @@ in {
           password = "secret";
           timeout = 1.5;
         };
-      };
+      } '';
     };
 
     secretFile = mkOption {
@@ -393,7 +393,7 @@ in {
       description = ''
         Secret options which will be appended to nextcloud's config.php file (written as JSON, in the same
         form as the <xref linkend="opt-services.nextcloud.extraOptions"/> option), for example
-        '{"redis":{"password":"secret"}}'.
+        <programlisting>{"redis":{"password":"secret"}}</programlisting>.
       '';
     };
   };
@@ -513,7 +513,11 @@ in {
 
             $EXTRACONFIG = json_decode(file_get_contents("${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}"), true);
 
-            $CONFIG = array_merge($CONFIG, $EXTRACONFIG);
+            if (json_last_error() !== JSON_ERROR_NONE) {
+              throw new \RuntimeException(sprintf("Cannot decode %s, because: %s", $filename, json_last_error_msg()));
+            }
+
+            $CONFIG = array_replace_recursive($CONFIG, $EXTRACONFIG);
             ${optionalString (cfg.secretFile != null) ''
               $CONFIG = array_merge($CONFIG, nix_read_file(
                 ${cfg.secretFile}),
