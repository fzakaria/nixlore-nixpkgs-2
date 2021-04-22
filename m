From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/matrix-synapse: remove uploads_path
Date: Thu, 22 Apr 2021 19:56:22 +0000
Message-ID: <120260.patch.f11483c8bd93@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260/commits/f11483c8bd93c8866ed659673429ad6189f36e22
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed here: https://github.com/matrix-org/synapse/pull/9462
---
 nixos/modules/services/misc/matrix-synapse.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 0ce9d8d40049..dbf3f9f38abd 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -49,7 +49,6 @@ let
     # Media Store
     inherit (cfg) max_upload_size max_image_pixels dynamic_thumbnails;
     media_store_path = "${cfg.dataDir}/media";
-    uploads_path = "${cfg.dataDir}/uploads"; # https://github.com/matrix-org/synapse/pull/9462
   } // optionalAttrs cfg.url_preview_enabled {
     url_preview_enabled = true;
     url_preview_ip_range_blacklist = cfg.url_preview_ip_range_blacklist;
