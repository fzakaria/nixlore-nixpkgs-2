From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapraid: fix evaluation
Date: Wed, 08 Dec 2021 15:02:53 +0000
Message-ID: <149646.patch.6dc498b75fe8@nixpkgs.nixlore.dev>
In-Reply-To: <149646@nixpkgs.nixlore.dev>
References: <149646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149646/commits/6dc498b75fe8600af930fde92d8e18c035c31efc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use string concatenation operator (`+`) instead of incorrect list concatenation operator (`++`)

(cherry picked from commit 28db2a481da0c4372293a9909f3c508ab59d6cbb)
---
 nixos/modules/tasks/snapraid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/snapraid.nix b/nixos/modules/tasks/snapraid.nix
index ff956f306709..c8dde5b48993 100644
--- a/nixos/modules/tasks/snapraid.nix
+++ b/nixos/modules/tasks/snapraid.nix
@@ -207,7 +207,7 @@ in
             SystemCallArchitectures = "native";
             SystemCallFilter = "@system-service";
             SystemCallErrorNumber = "EPERM";
-            CapabilityBoundingSet = "CAP_DAC_OVERRIDE" ++
+            CapabilityBoundingSet = "CAP_DAC_OVERRIDE" +
               lib.optionalString cfg.touchBeforeSync " CAP_FOWNER";
 
             ProtectSystem = "strict";
