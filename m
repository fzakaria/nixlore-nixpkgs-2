From: "Marcelo Zabani" <mzabani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove `warp-routing` option as it is unused
Date: Wed, 07 Jun 2023 22:27:15 +0000
Message-ID: <236539.patch.ae4a916517bc@nixpkgs.nixlore.dev>
In-Reply-To: <236539@nixpkgs.nixlore.dev>
References: <236539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236539/commits/ae4a916517bcc55f139cef1757685ca01e2ad7e8
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 841e48b2b755..6433620aa54a 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -176,18 +176,6 @@ in
             '';
           };
 
-          warp-routing = {
-            enabled = mkOption {
-              type = with types; nullOr bool;
-              default = null;
-              description = lib.mdDoc ''
-                Enable warp routing.
-
-                See [https://developers.cloudflare.com/cloudflare-one/tutorials/warp-to-tunnel/](Connect from WARP to a private network on Cloudflare using Cloudflare Tunnel).
-              '';
-            };
-          };
-
           default = mkOption {
             type = types.str;
             description = lib.mdDoc ''
