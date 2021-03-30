From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] services/nextcloud: impossible error message
Date: Tue, 30 Mar 2021 18:28:11 +0000
Message-ID: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/3fbc2a433d76115730ef159d712fae78a1e5631a
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b2dd3514890c..f8082d7544c1 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -783,7 +783,7 @@ in {
 
             $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
               "${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}",
-              "decoding json extra options file failed"
+              "impossible: this should never happen (decoding generated extraOptions file %s failed)"
             ));
 
             ${optionalString (cfg.secretFile != null) ''
