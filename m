From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/matrix-synapse: verbose, bcrypt_rounds coerceTo int
Date: Thu, 22 Apr 2021 19:56:20 +0000
Message-ID: <120260.patch.79d740e41e29@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260/commits/79d740e41e29abf733c9513d3d41ddd7563da7c9
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why they were ever strings. This converts the strings to
integers if that was how th user specified it.
---
 nixos/modules/services/misc/matrix-synapse.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 0546af1de919..07aff923249d 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -304,8 +304,8 @@ in
         '';
       };
       verbose = mkOption {
-        type = types.str;
-        default = "0";
+        type = with types; coercedTo string toInt int;
+        default = 0;
         description = "Logging verbosity level.";
       };
       rc_message = mkOption {
@@ -562,8 +562,8 @@ in
         '';
       };
       bcrypt_rounds = mkOption {
-        type = types.str;
-        default = "12";
+        type = with types; coercedTo string toInt int;
+        default = 12;
         description = ''
           Set the number of bcrypt rounds used to generate password hash.
           Larger numbers increase the work factor needed to generate the hash.
