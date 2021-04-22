From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/matrix-synapse: remove tls_dh_params_path
Date: Thu, 22 Apr 2021 19:56:23 +0000
Message-ID: <120260.patch.27d988a41ec3@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260/commits/27d988a41ec3546966a28614739fcfbee6f1c7e0
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synapse's cipher string has been updated to require ECDH key exchange.
Configuring and generating dh_params is no longer required, and they will be ignored.
https://github.com/matrix-org/synapse/issues/4229
https://github.com/matrix-org/synapse/blob/develop/CHANGES.md#features-48
---
 nixos/modules/services/misc/matrix-synapse.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index dbf3f9f38abd..ae1fa8f63595 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -26,7 +26,6 @@ let
 
     # TLS
     inherit (cfg) tls_certificate_path tls_private_key_path no_tls;
-    inherit (cfg) tls_dh_params_path; # deprecated, but keeping for backwards compatibility
 
     # Federation
 
@@ -193,14 +192,6 @@ in
           speaking TLS directly.
         '';
       };
-      tls_dh_params_path = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "${cfg.dataDir}/homeserver.tls.dh";
-        description = ''
-          PEM dh parameters for ephemeral keys
-        '';
-      };
       server_name = mkOption {
         type = types.str;
         example = "example.com";
@@ -790,6 +781,10 @@ in
     (mkRemovedOptionModule (optionPath "user_creation_max_duration") ''
       The `user_creation_max_duration` option has been removed.
     '')
+    (mkRemovedOptionModule (optionPath "tls_dh_params_path") ''
+      The `tls_dh_params_path` option was been removed in `matrix-synapse` v0.99.0
+      since configuring and generating dh_params is no longer required.
+    '')
     (mkRemovedOptionModule (optionPath "trusted_third_party_id_servers") ''
       The `trusted_third_party_id_servers` option as been removed in `matrix-synapse` v1.4.0
       as the behavior is now obsolete.
