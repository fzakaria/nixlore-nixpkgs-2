From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ethminer: fix option types for maxPower, recheckInterval
Date: Mon, 04 Apr 2022 17:18:05 +0000
Message-ID: <167207.patch.475252a2a643@nixpkgs.nixlore.dev>
In-Reply-To: <167207@nixpkgs.nixlore.dev>
References: <167207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167207/commits/475252a2a6432cbb36e5c8e6e498a2f6e8cd8837
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither power nor time intervals can be negative, let's use unsigned
int.

(cherry picked from commit 25daed6ec9479543f2e2ff4d7b070bf827058f52)
---
 nixos/modules/services/misc/ethminer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
index 971d6af242b0..a6c52e394996 100644
--- a/nixos/modules/services/misc/ethminer.nix
+++ b/nixos/modules/services/misc/ethminer.nix
@@ -22,7 +22,7 @@ in
       };
 
       recheckInterval = mkOption {
-        type = types.int;
+        type = types.ints.unsigned;
         default = 2000;
         description = "Interval in milliseconds between farm rechecks.";
       };
@@ -70,7 +70,7 @@ in
       };
 
       maxPower = mkOption {
-        type = types.int;
+        type = types.ints.unsigned;
         default = 113;
         description = "Miner max watt usage.";
       };
