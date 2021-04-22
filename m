From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/matrix-synapse: remove user_creation_max_duration
Date: Thu, 22 Apr 2021 19:56:21 +0000
Message-ID: <120260.patch.8a7740ecc5f1@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260/commits/8a7740ecc5f1ed258132ffc7fa3a7f25c4710690
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option was removed in 2016 by this commit:
https://github.com/matrix-org/synapse/commit/1c4f05db41eab20f8be4ac2dac0f7e86b0b7e1fd
---
 nixos/modules/services/misc/matrix-synapse.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 07aff923249d..0ce9d8d40049 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -553,14 +553,6 @@ in
           from a precalculated list.
         '';
       };
-      user_creation_max_duration = mkOption {
-        type = types.str;
-        default = "1209600000";
-        description = ''
-          Sets the expiry for the short term user creation in
-          milliseconds. The default value is two weeks.
-        '';
-      };
       bcrypt_rounds = mkOption {
         type = with types; coercedTo string toInt int;
         default = 12;
@@ -796,6 +788,9 @@ in
       (optionPath [ "rc_federation" "concurrent" ]))
 
     # Removed Options
+    (mkRemovedOptionModule (optionPath "user_creation_max_duration") ''
+      The `user_creation_max_duration` option has been removed.
+    '')
     (mkRemovedOptionModule (optionPath "trusted_third_party_id_servers") ''
       The `trusted_third_party_id_servers` option as been removed in `matrix-synapse` v1.4.0
       as the behavior is now obsolete.
