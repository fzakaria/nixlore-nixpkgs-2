From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/matrix-synapse: remove expire_access_token
Date: Thu, 22 Apr 2021 19:56:24 +0000
Message-ID: <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260/commits/aeb092a94eabd7da029ccd25e3805b0048e5f57b
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/synapse/pull/5782
https://github.com/matrix-org/synapse/blob/develop/CHANGES.md#deprecations-and-removals-20
---
 nixos/modules/services/misc/matrix-synapse.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index ae1fa8f63595..7b04bf278a83 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -64,7 +64,6 @@ let
 
     # Registration
     inherit (cfg) enable_registration registration_shared_secret bcrypt_rounds allow_guest_access;
-    inherit (cfg) user_creation_max_duration; # deprecated, but keeping for backwards compatibility
 
     account_threepid_delegates = filterAttrs (_: v: v != null) {
       inherit (cfg.account_threepid_delegates) email msisdn;
@@ -77,7 +76,6 @@ let
 
     # API Configuration
     inherit (cfg) macaroon_secret_key app_service_config_files room_prejoin_state;
-    inherit (cfg) expire_access_token; # deprecated by https://github.com/matrix-org/synapse/pull/5782
 
     # Signing Keys
     inherit (cfg) key_refresh_interval;
@@ -605,13 +603,6 @@ in
           Secret key for authentication tokens
         '';
       };
-      expire_access_token = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable access token expiration.
-        '';
-      };
       key_refresh_interval = mkOption {
         type = types.str;
         default = "1d";
@@ -785,6 +776,10 @@ in
       The `tls_dh_params_path` option was been removed in `matrix-synapse` v0.99.0
       since configuring and generating dh_params is no longer required.
     '')
+    (mkRemovedOptionModule (optionPath "expire_access_token") ''
+      The `expire_access_token` option was been removed in `matrix-synapse` v1.3.0
+      since it was non-functional.
+    '')
     (mkRemovedOptionModule (optionPath "trusted_third_party_id_servers") ''
       The `trusted_third_party_id_servers` option as been removed in `matrix-synapse` v1.4.0
       as the behavior is now obsolete.
