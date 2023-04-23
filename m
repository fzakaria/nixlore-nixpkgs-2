From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.mautrix-facebook: Add required configuration options
Date: Sun, 23 Apr 2023 10:50:53 +0000
Message-ID: <227772.patch.a8f9e0acb77b@nixpkgs.nixlore.dev>
In-Reply-To: <227772@nixpkgs.nixlore.dev>
References: <227772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227772/commits/a8f9e0acb77b43a607bb88537ee0db8935fbcc27
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mautrix/facebook/blob/bffbea2d37c2659200e206372d2d8d2f29b7e6fd/mautrix_facebook/example-config.yaml#L309-L324
---
 nixos/modules/services/matrix/mautrix-facebook.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/matrix/mautrix-facebook.nix b/nixos/modules/services/matrix/mautrix-facebook.nix
index e995f1aecf27..1400bc7c1167 100644
--- a/nixos/modules/services/matrix/mautrix-facebook.nix
+++ b/nixos/modules/services/matrix/mautrix-facebook.nix
@@ -51,6 +51,16 @@ in {
                 send = "cross-signed-tofu";
                 share = "cross-signed-tofu";
               };
+
+              delete_keys = {
+                delete_fully_used_on_decrypt = false;
+                delete_on_device_delete = false;
+                delete_outbound_on_ack = false;
+                delete_prev_on_new_session = false;
+                dont_store_outbound = false;
+                periodically_delete_expired = false;
+                ratchet_on_decrypt = false;
+              };
             };
             username_template = "facebook_{userid}";
           };
