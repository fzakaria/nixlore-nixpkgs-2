From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-synapse: fix type of certificate options
Date: Sun, 20 Aug 2023 22:15:02 +0000
Message-ID: <250430.patch.2fc73d0977a7@nixpkgs.nixlore.dev>
In-Reply-To: <250430@nixpkgs.nixlore.dev>
References: <250430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250430/commits/2fc73d0977a73b2f99e661fb34b6c9e1e18e9fdb
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index ef69a8adebb0..194a452074d4 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -374,7 +374,7 @@ in {
             };
 
             tls_certificate_path = mkOption {
-              type = types.nullOr types.str;
+              type = types.nullOr types.path;
               default = null;
               example = "/var/lib/acme/example.com/fullchain.pem";
               description = lib.mdDoc ''
@@ -387,7 +387,7 @@ in {
             };
 
             tls_private_key_path = mkOption {
-              type = types.nullOr types.str;
+              type = types.nullOr types.path;
               default = null;
               example = "/var/lib/acme/example.com/key.pem";
               description = lib.mdDoc ''
