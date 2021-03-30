From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] services/nextcloud: more consistent code
Date: Tue, 30 Mar 2021 18:28:07 +0000
Message-ID: <118093.patch.ef75aab61257@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/ef75aab6125710231873bc04b9a6507228d4e814
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 3481e27c4832..d78c90974a68 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -739,12 +739,11 @@ in {
               ${objectstoreConfig}
             ];
 
-            $EXTRACONFIG = nix_decode_json_file(
+            $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
               "${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}",
               "decoding json extra options file failed"
-            );
+            ));
 
-            $CONFIG = array_replace_recursive($CONFIG, $EXTRACONFIG);
             ${optionalString (cfg.secretFile != null) ''
               $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
                 "${cfg.secretFile}",
